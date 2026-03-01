class Sdefq < Formula
  desc "Query macOS AppleScript dictionaries (SDEF) from the command line"
  homepage "https://github.com/benlenarts/sdefq"
  url "https://github.com/benlenarts/sdefq/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "924b95d89c2ef0db169e2d1e02d5c6eb42854f2c5135e884fe4cf5ab670033bc"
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
