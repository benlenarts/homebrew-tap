class Sdefq < Formula
  desc "Query macOS AppleScript dictionaries (SDEF) from the command line"
  homepage "https://github.com/benlenarts/sdefq"
  url "https://github.com/benlenarts/sdefq/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "f9b84df9886c421d9a70e5564d0ca382d242b18ce08fcc0e08be61b30247e69f"
  license "ISC"

  depends_on :macos

  def install
    libexec.install "sdef", "bin"
    bin.install_symlink libexec/"bin/sdefq"
  end

  test do
    assert_match "usage", shell_output("#{bin}/sdefq --help")
  end
end
