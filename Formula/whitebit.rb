class Whitebit < Formula
  desc "WhiteBIT Exchange CLI"
  homepage "https://github.com/whitebit-exchange/whitebit-cli"
  version "1.0.5"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/whitebit-exchange/whitebit-cli/releases/download/v1.0.5/whitebit-darwin-arm64"
      sha256 "22e9184bf032f2b1be354b0fbf2222a9c55af4bfbb1646748d5bf181a9f0e8fb"
    end
    on_intel do
      url "https://github.com/whitebit-exchange/whitebit-cli/releases/download/v1.0.5/whitebit-darwin-x64"
      sha256 "7c26914a76d7d22cf188765820e8a0ecb25219338e5203333173959f29aa7260"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/whitebit-exchange/whitebit-cli/releases/download/v1.0.5/whitebit-linux-arm64"
      sha256 "99441d65e98702affd9880b05591522c4282db7d922d8219d46ef997cd3b6482"
    end
    on_intel do
      url "https://github.com/whitebit-exchange/whitebit-cli/releases/download/v1.0.5/whitebit-linux-x64"
      sha256 "a321e6182bad2089592cf01848788bfa2ec6212bb731942ddea5782252858314"
    end
  end

  def install
    bin.install Dir["whitebit-*"].first => "whitebit"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/whitebit --version")
  end
end
