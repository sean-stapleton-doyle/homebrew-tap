class Maketex < Formula
  desc "Modern, zero-config C++ replacement for latexmk"
  homepage "https://github.com/sean-stapleton-doyle/maketex"
  version "1.4.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/sean-stapleton-doyle/maketex/releases/download/v1.4.0/maketex-1.4.0-macos-arm64.tar.gz"
      sha256 "db4a46eb3de6d8e9e4690435015beda038957e0309b1a0737f1083b54146dba6"
    else
      url "https://github.com/sean-stapleton-doyle/maketex/releases/download/v1.4.0/maketex-1.4.0-macos-x86_64.tar.gz"
      sha256 "13b5fa51510efd15c2bc4f23c6a6781956a66e1ec37ecb61589148113ee421b1"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/sean-stapleton-doyle/maketex/releases/download/v1.4.0/maketex-1.4.0-linux-arm64.tar.gz"
      sha256 "3b3f9290207e290f177d9d5cff628ba94d5e498b498976e42e6c12438a7dee81"
    else
      url "https://github.com/sean-stapleton-doyle/maketex/releases/download/v1.4.0/maketex-1.4.0-linux-x86_64.tar.gz"
      sha256 "5b8175ec854671112106a9034649df12c4e910cb54ecad8687c4432aaa0476bf"
    end
  end

  def install
    bin.install "bin/maketex"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/maketex --version")
  end
end
