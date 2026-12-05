class Maketex < Formula
  desc "Modern, zero-config C++ replacement for latexmk"
  homepage "https://github.com/sean-stapleton-doyle/maketex"
  version "1.4.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/sean-stapleton-doyle/maketex/releases/download/v1.4.1/maketex-1.4.1-macos-arm64.tar.gz"
      sha256 "3b4fedf5799d0bc64584123882cbcca40e834742eb7b4a796a5e0c32931cc0fc"
    else
      url "https://github.com/sean-stapleton-doyle/maketex/releases/download/v1.4.1/maketex-1.4.1-macos-x86_64.tar.gz"
      sha256 "e52f0f5db535ce970e694c5d90855876406c8981461356e7c4bb95e531d7508d"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/sean-stapleton-doyle/maketex/releases/download/v1.4.1/maketex-1.4.1-linux-arm64.tar.gz"
      sha256 "5305d0164311680ca0fae63780199e8d253efc770752e3f9faa30ae29dd1e673"
    else
      url "https://github.com/sean-stapleton-doyle/maketex/releases/download/v1.4.1/maketex-1.4.1-linux-x86_64.tar.gz"
      sha256 "ddce109ab6ea351547b0f0acc7ad8e1289b6cac49b310c27c003533b30bc4367"
    end
  end

  def install
    bin.install "bin/maketex"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/maketex --version")
  end
end
