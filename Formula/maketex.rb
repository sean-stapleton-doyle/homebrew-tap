class Maketex < Formula
  desc "Modern, zero-config C++ replacement for latexmk"
  homepage "https://github.com/sean-stapleton-doyle/maketex"
  version "1.5.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/sean-stapleton-doyle/maketex/releases/download/v1.5.1/maketex-1.5.1-macos-arm64.tar.gz"
      sha256 "c2ef09d79ca11e5e350b81ba9101aac6564172a62724d60fc5685357508f7a60"
    else
      url "https://github.com/sean-stapleton-doyle/maketex/releases/download/v1.5.1/maketex-1.5.1-macos-x86_64.tar.gz"
      sha256 "7e833955108091562a4650fde2c9f8d2f11dce6e3ea5ef656d56d996e90a86de"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/sean-stapleton-doyle/maketex/releases/download/v1.5.1/maketex-1.5.1-linux-arm64.tar.gz"
      sha256 "121dc514c604f1476fc54c6a9fce7059b170c3f0a237f219f0b51f3d076e4399"
    else
      url "https://github.com/sean-stapleton-doyle/maketex/releases/download/v1.5.1/maketex-1.5.1-linux-x86_64.tar.gz"
      sha256 "5a6f95065455f893c8ab4a4944a5dd56fd1fd1852a5464b46d5555b4c4bb522e"
    end
  end

  def install
    bin.install "bin/maketex"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/maketex --version")
  end
end
