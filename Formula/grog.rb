class Grog < Formula
  desc "Grog build system CLI"
  homepage "https://github.com/chrismatix/grog"
  version "v0.51.1"
  license "MIT"
  conflicts_with "grog-full", because: "both install a grog binary"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/chrismatix/grog/releases/download/v0.51.1/grog-darwin-arm64"
      sha256 "d7db65524a6f79743d7bf150f355855b5f67de3e042f191871c4e7798ed865ba"
    else
      url "https://github.com/chrismatix/grog/releases/download/v0.51.1/grog-darwin-amd64"
      sha256 "0a9e756073dcbb2a42993ed065750b8914aff06212540c02f0998e37fcdfc837"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/chrismatix/grog/releases/download/v0.51.1/grog-linux-arm64"
      sha256 "2ceea5c5780cda3ed219c9dbfb5abf7f979e4cca0f4abbd4a1508c97b95fed08"
    else
      url "https://github.com/chrismatix/grog/releases/download/v0.51.1/grog-linux-amd64"
      sha256 "1ebd47523ba69fef896972831b2376862e8b4053a77078f35992db94f20affcb"
    end
  end

  def install
    bin.install Dir["grog-*"].first => "grog"
    chmod 0755, bin/"grog"
  end

  test do
    system "#{bin}/grog", "--version"
  end
end
