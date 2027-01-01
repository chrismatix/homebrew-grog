class GrogFull < Formula
  desc "Grog build system CLI"
  homepage "https://github.com/chrismatix/grog"
  version "v0.51.1"
  license "MIT"
  conflicts_with "grog", because: "both install a grog binary"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/chrismatix/grog/releases/download/v0.51.1/grog-full-darwin-arm64"
      sha256 "91f2834613d61730da1a899c88388c77cbb6e07992acb2671285717ed9fa0562"
    else
      url "https://github.com/chrismatix/grog/releases/download/v0.51.1/grog-full-darwin-amd64"
      sha256 "a77c30a6bb90b0c60d0f7ff850ff441856474b6e4dc93595e13aac0f57f7126c"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/chrismatix/grog/releases/download/v0.51.1/grog-full-linux-arm64"
      sha256 "d244a3d32bed009460150cc5c2ac030cdf27d99afed3b9efdda7fb2a6e9a57a9"
    else
      url "https://github.com/chrismatix/grog/releases/download/v0.51.1/grog-full-linux-amd64"
      sha256 "10342fb241e17d3212360ff39398c088de966596385ad1e01e6f7de3e2841364"
    end
  end

  def install
    bin.install Dir["grog-full-*"].first => "grog"
    chmod 0755, bin/"grog"
  end

  test do
    system "#{bin}/grog", "--version"
  end
end
