# MeshTerm for Homebrew

[MeshTerm](https://meshterm.net) is a full-featured TUI MeshCore client for your terminal.
This repository lets you install it with [Homebrew](https://brew.sh), on a Mac with Apple
silicon and on Linux.

## Install

```sh
brew install jpmartineau/meshterm/meshterm
```

Type the full name, with its two slashes. Homebrew trusts only its own repositories. The
full name tells Homebrew that you trust this one formula, and Homebrew can ask you to
confirm. A short `brew install meshterm` does not find MeshTerm.

Then start it:

```sh
meshterm
```

Do you not have a radio yet? `meshterm --mock` runs the complete app on a simulated mesh.
You can look at the app before you buy anything.

On a Mac, the terminal needs permission for Bluetooth, if your radio connects by
Bluetooth. The guide
[When a companion does not connect](https://github.com/jpmartineau/MeshTerm/blob/main/docs/guide/connecting.md)
has the steps for each system.

## Intel Macs

On an Intel Mac, use the
[download for Intel Macs](https://github.com/jpmartineau/MeshTerm#macos-download-it-with-curl)
instead. It is one file, and it is ready in seconds.

Homebrew stopped its ready-made packages for Intel Macs in September 2026. So on an Intel
Mac, Homebrew must build Python and eight other packages from their source before it can
install MeshTerm. That takes more than 30 minutes, it needs the Xcode Command Line Tools,
and this repository does not test it.

## Update

```sh
brew update
brew upgrade meshterm
```

This repository takes each new release of MeshTerm by itself, usually in less than one
day. It installs the release on a Mac and on Linux first, and it keeps the previous
release if that installation fails.

## Remove

```sh
brew uninstall meshterm
brew untap jpmartineau/meshterm
```

MeshTerm keeps your messages, your contacts, and your preferences in the folder
`~/.meshterm`. Homebrew does not touch that folder. Thus an update keeps your data, and so
does a removal. Delete the folder yourself if you want to remove the data too.

## The newest changes

To install MeshTerm from its newest source, before the release of those changes:

```sh
brew install --HEAD jpmartineau/meshterm/meshterm
```

## What Homebrew installs

Homebrew installs Python 3.14 if you do not have it. It then installs MeshTerm and its
libraries in a folder of their own, so they change nothing in your other Python projects.
Each library has the version that the release of MeshTerm was tested with.

## Problems

Report a problem in the
[issues of MeshTerm](https://github.com/jpmartineau/MeshTerm/issues), and say that you
installed MeshTerm with Homebrew. You can also ask on the
[Discord server](https://discord.gg/AZwe5Uvb3S) of MeshTerm.

## Licence

MeshTerm and this repository have the Apache License 2.0. Refer to [LICENSE](LICENSE).
