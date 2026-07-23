class Whitebit < Formula
  desc "WhiteBIT Exchange CLI"
  homepage "https://github.com/whitebit-exchange/whitebit-cli"
  version "1.0.3"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/whitebit-exchange/whitebit-cli/releases/download/v1.0.3/whitebit-darwin-arm64"
      sha256 "17a83f11b6bca0e57106b516d11f346991a16f2779bf5af78bb2b53f9d71c0aa"
    end
    on_intel do
      url "https://github.com/whitebit-exchange/whitebit-cli/releases/download/v1.0.3/whitebit-darwin-x64"
      sha256 "a056b870cfce72281d956b2c3d7df361c70bf9e41a1692109db4a6f8fe466dde"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/whitebit-exchange/whitebit-cli/releases/download/v1.0.3/whitebit-linux-arm64"
      sha256 "4309bcf4eb70b9b5d40baa65ae7a470855845ae1902474cf6683a3beead23d5e"
    end
    on_intel do
      url "https://github.com/whitebit-exchange/whitebit-cli/releases/download/v1.0.3/whitebit-linux-x64"
      sha256 "11a7936342186ecf97f489840cd02ad9f74bc146f3ac6668c7df3199a3ddfe93"
    end
  end

  def install
    bin.install Dir["whitebit-*"].first => "whitebit"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/whitebit --version")
  end
end
