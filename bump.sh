#!/bin/bash
# Write a release of MeshTerm into the formula: the address of its source archive and the
# checksum of that archive.
#
# Usage: bump.sh [TAG]
#
# With no TAG, the script asks GitHub for the newest release of MeshTerm, and it never
# goes back to an older release than the one in the formula. With a TAG, it writes that
# release, older or newer. It prints the tag that the formula has when it stops.
#
# The layout is the one that `brew style` asks of each shell script in a tap.
set -euo pipefail

repo="https://github.com/jpmartineau/MeshTerm"
formula="$(dirname "$0")/Formula/meshterm.rb"

# Is version $1 newer than version $2? Each is three numbers with dots between them.
newer()
{
  local -a a b
  local i
  IFS=. read -r -a a <<<"$1"
  IFS=. read -r -a b <<<"$2"
  for i in 0 1 2
  do
    if [[ "${a[i]:-0}" -gt "${b[i]:-0}" ]]
    then
      return 0
    fi
    if [[ "${a[i]:-0}" -lt "${b[i]:-0}" ]]
    then
      return 1
    fi
  done
  return 1
}

# Print the SHA-256 checksum of file $1. macOS has `shasum`, and a small Linux system
# can have only `sha256sum`.
checksum()
{
  if command -v sha256sum >/dev/null 2>&1
  then
    sha256sum "$1" | cut -d' ' -f1
  else
    shasum -a 256 "$1" | cut -d' ' -f1
  fi
}

tag="${1:-}"
if [[ -z "${tag}" ]]
then
  # The page of the newest release redirects to an address that ends with its tag. This
  # needs no API, so the API limit of a shared runner cannot stop it.
  latest="$(curl -fsSL -o /dev/null -w '%{url_effective}' "${repo}/releases/latest")"
  tag="${latest##*/}"
  current="$(sed -nE 's|^  url ".*/tags/v([0-9.]+)\.tar\.gz"$|\1|p' "${formula}")"
  if ! newer "${tag#v}" "${current}"
  then
    echo "v${current}"
    exit 0
  fi
fi
case "${tag}" in
  v[0-9]*.[0-9]*.[0-9]*) ;;
  *)
    echo "bump.sh: '${tag}' is not a release tag of MeshTerm" >&2
    exit 1
    ;;
esac

url="${repo}/archive/refs/tags/${tag}.tar.gz"
archive="$(mktemp)"
trap 'rm -f "${archive}"' EXIT
curl -fsSL -o "${archive}" "${url}"
sha="$(checksum "${archive}")"
if [[ "${#sha}" -ne 64 ]]
then
  echo "bump.sh: no checksum for ${url}" >&2
  exit 1
fi

# `-i.bak` is the one form that the sed of macOS and the sed of Linux both accept.
sed -i.bak -E \
  -e "s|^  url \".*\"\$|  url \"${url}\"|" \
  -e "s|^  sha256 \".*\"\$|  sha256 \"${sha}\"|" \
  "${formula}"
rm "${formula}.bak"

echo "${tag}"
