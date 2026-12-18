class Maketex < Formula
  desc "Modern, zero-config C++ replacement for latexmk"
  homepage "https://github.com/sean-stapleton-doyle/maketex"
  version "1.6.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/sean-stapleton-doyle/maketex/releases/download/v1.6.0/maketex-1.6.0-macos-arm64.tar.gz"
      sha256 "034835ce86902cbdb8d233957cf97af03a566b3c3accd24a7f7d8a5959bd8ade"
    else
      url "https://github.com/sean-stapleton-doyle/maketex/releases/download/v1.6.0/maketex-1.6.0-macos-x86_64.tar.gz"
      sha256 "85e9eed07d23d14aeff52ecbd37764ae8dd19c708368b366843f0aa46952853d"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/sean-stapleton-doyle/maketex/releases/download/v1.6.0/maketex-1.6.0-linux-arm64.tar.gz"
      sha256 "68833c5716e13296665e142516f8af45159c919aaf4e5a58f5521c6e45e484e1"
    else
      url "https://github.com/sean-stapleton-doyle/maketex/releases/download/v1.6.0/maketex-1.6.0-linux-x86_64.tar.gz"
      sha256 "f8d91f78c9c7fcfd3b50cff22f1f6756c130807b95d952907b20048e574ae1f2"
    end
  end

  def install
    bin.install "bin/maketex"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/maketex --version")
  end
end
