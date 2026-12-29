class Meshterm < Formula
  include Language::Python::Virtualenv

  desc "Full-featured TUI MeshCore client for your terminal"
  homepage "https://meshterm.net"
  url "https://github.com/jpmartineau/MeshTerm/archive/refs/tags/v1.0.7.tar.gz"
  sha256 "86caabd90ca955233ad4c7761e0b19ce12348c18f6168745d1818700b6baf489"
  license "Apache-2.0"
  head "https://github.com/jpmartineau/MeshTerm.git", branch: "main"

  depends_on "python@3.14"

  # The installation downloads the libraries from PyPI. The test uses the simulator, so
  # it needs no network.
  allow_network_access! :build

  def install
    # The environment does not read the Python packages of other formulae, so MeshTerm
    # keeps working when the user removes one of them.
    virtualenv_create(libexec, "python3.14", system_site_packages: false)

    # The downloads of MeshTerm are built the same way: wheels from PyPI, with each
    # library at the version in `packaging/constraints.txt`. A release of MeshTerm is
    # tested with those versions, and a radio answered each of them over Bluetooth.
    system "python3.14", "-m", "pip", "--python=#{libexec}/bin/python", "install",
           "--constraint=packaging/constraints.txt", buildpath

    bin.install_symlink libexec/"bin/meshterm"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/meshterm --version") unless build.head?

    # The simulator needs no radio. Its list of contacts proves that the libraries load
    # and that MeshTerm can make its database.
    assert_match "Yagi-Repeater", shell_output("#{bin}/meshterm --mock contacts")
  end
end
