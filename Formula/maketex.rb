class Maketex < Formula
  desc "Modern, zero-config C++ replacement for latexmk"
  homepage "https://github.com/sean-stapleton-doyle/maketex"
  version "1.5.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/sean-stapleton-doyle/maketex/releases/download/v1.5.0/maketex-1.5.0-macos-arm64.tar.gz"
      sha256 "679df0dc285f8c2e7136f6090f54a18beb7b1e99013065116666da39778f9e11"
    else
      url "https://github.com/sean-stapleton-doyle/maketex/releases/download/v1.5.0/maketex-1.5.0-macos-x86_64.tar.gz"
      sha256 "e529050d4b9a4c999482c272d47d9316a2788d862fb5328b9a656decdaad4e58"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/sean-stapleton-doyle/maketex/releases/download/v1.5.0/maketex-1.5.0-linux-arm64.tar.gz"
      sha256 "c954317baf65f96afc8c60a69227a3f25543539bbe3e4872275bcc9ab50206eb"
    else
      url "https://github.com/sean-stapleton-doyle/maketex/releases/download/v1.5.0/maketex-1.5.0-linux-x86_64.tar.gz"
      sha256 "de3cd6550f0c44a88f9ef56f1ae08186f277cd85ef6e759efea3480a5f72a959"
    end
  end

  def install
    bin.install "bin/maketex"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/maketex --version")
  end
end
