class Whitebit < Formula
  desc "WhiteBIT Exchange CLI"
  homepage "https://github.com/whitebit-exchange/whitebit-cli"
  version "1.0.2"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/whitebit-exchange/whitebit-cli/releases/download/v1.0.2/whitebit-darwin-arm64"
      sha256 "6f536a9de7e32c4d6fe9c3f9579a574188d7691b16c3c502d534cc7bdaecc287"
    end
    on_intel do
      url "https://github.com/whitebit-exchange/whitebit-cli/releases/download/v1.0.2/whitebit-darwin-x64"
      sha256 "4ed4c2b95c35af4c6ca33254c731400418bea435c4382ee0034458725a77fef6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/whitebit-exchange/whitebit-cli/releases/download/v1.0.2/whitebit-linux-arm64"
      sha256 "35d30c54dbefad2c55e0d74dda343c7dd5e40f1f40efdee07a34b01b81cddfa7"
    end
    on_intel do
      url "https://github.com/whitebit-exchange/whitebit-cli/releases/download/v1.0.2/whitebit-linux-x64"
      sha256 "6cefce8de50ebc01e229b2d40c8de328198c35390ae9566d788df0c4eb59b81b"
    end
  end

  def install
    bin.install Dir["whitebit-*"].first => "whitebit"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/whitebit --version")
  end
end
