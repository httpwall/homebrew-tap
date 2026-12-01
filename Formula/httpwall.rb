# Homebrew formula (tap httpwall/tap). HTTPWall is a Linux server product:
# this formula is for Homebrew on Linux only, and there are no macOS builds.
# Homebrew names the class after the formula (httpwall.rb).
class Httpwall < Formula
  desc "L7 protection script: WAF, bot checks, flood defense"
  homepage "https://httpwall.com/"
  version "0.1.0"
  license :cannot_represent

  depends_on :linux

  on_linux do
    on_intel do
      url "https://get.httpwall.com/releases/0.1.0/httpwall-0.1.0-linux-amd64.tar.gz"
      sha256 "ba377bac2e373266ebf4addd07d3aab2343a4c01113268ba3793cd9c29a13587"
    end
    on_arm do
      url "https://get.httpwall.com/releases/0.1.0/httpwall-0.1.0-linux-arm64.tar.gz"
      sha256 "077c9d0cc17ae0fe670b15505de3470146cdb21de7b27addc398818b4893ba02"
    end
  end

  def install
    libexec.install Dir["usr/lib/httpwall/*"]
    doc.install Dir["usr/share/doc/httpwall/*"]
    bin.install_symlink libexec/"bin/httpwall"
  end

  test do
    assert_match "httpwall #{version}", shell_output("#{bin}/httpwall --version")
  end
end
