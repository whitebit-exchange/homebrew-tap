class Whitebit < Formula
  desc "WhiteBIT Exchange CLI"
  homepage "https://github.com/whitebit-exchange/whitebit-cli"
  version "1.0.4"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/whitebit-exchange/whitebit-cli/releases/download/v1.0.4/whitebit-darwin-arm64"
      sha256 "720789637be3a135bf251d5acfe332efab99faaf4ec36b17a07afdc5788aac7e"
    end
    on_intel do
      url "https://github.com/whitebit-exchange/whitebit-cli/releases/download/v1.0.4/whitebit-darwin-x64"
      sha256 "eb2b2bf3dbd71f9d609053e2b3fd4ec4a01e4cfe41f1464918449935bd0d4f80"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/whitebit-exchange/whitebit-cli/releases/download/v1.0.4/whitebit-linux-arm64"
      sha256 "4ae13891df4118e980b22fcc2e695cf3f83d7acfc0aacfa3651dd5737fdb1ea1"
    end
    on_intel do
      url "https://github.com/whitebit-exchange/whitebit-cli/releases/download/v1.0.4/whitebit-linux-x64"
      sha256 "9bb0cf41281173a790950d64de6011d90bdae7c3ac5a16fa156468c4638421d3"
    end
  end

  def install
    bin.install Dir["whitebit-*"].first => "whitebit"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/whitebit --version")
  end
end
