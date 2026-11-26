class Maketex < Formula
  desc "Modern, zero-config C++ replacement for latexmk"
  homepage "https://github.com/sean-stapleton-doyle/maketex"
  version "0.2.2"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/sean-stapleton-doyle/maketex/releases/download/v0.2.2/maketex-0.2.2-macos-arm64.tar.gz"
      sha256 "1cc3f7b7168be9e7816e9ad9f86b59cd4cc7e854a70b7e860cfc4461817782d0"
    else
      url "https://github.com/sean-stapleton-doyle/maketex/releases/download/v0.2.2/maketex-0.2.2-macos-x86_64.tar.gz"
      sha256 "45cc54ddf176583c9f300d715c5b05e2124b112720ddfac914824b08b6d9b6b7"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/sean-stapleton-doyle/maketex/releases/download/v0.2.2/maketex-0.2.2-linux-arm64.tar.gz"
      sha256 "8985250c6ffa3747a4e83e84a590dd1f9843a533216e00be1abd3d3b84cb051b"
    else
      url "https://github.com/sean-stapleton-doyle/maketex/releases/download/v0.2.2/maketex-0.2.2-linux-x86_64.tar.gz"
      sha256 "fe0123472c78581a033ff3ffa15ce6a784799d52bb489c6e7b1c1cab628a802a"
    end
  end

  def install
    bin.install "bin/maketex"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/maketex --version")
  end
end
