class Maketex < Formula
  desc "Modern, zero-config C++ replacement for latexmk"
  homepage "https://github.com/sean-stapleton-doyle/maketex"
  version "1.3.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/sean-stapleton-doyle/maketex/releases/download/v1.3.0/maketex-1.3.0-macos-arm64.tar.gz"
      sha256 "2c93745b11ed91f9a9711aef0ee8e43cf6b03b3bb8d306c5cbd29dc4c37b25c8"
    else
      url "https://github.com/sean-stapleton-doyle/maketex/releases/download/v1.3.0/maketex-1.3.0-macos-x86_64.tar.gz"
      sha256 "8d8eb64284de622a6d283c37e08dce0b4bd9e9a43937ba5781cd682ecf57964b"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/sean-stapleton-doyle/maketex/releases/download/v1.3.0/maketex-1.3.0-linux-arm64.tar.gz"
      sha256 "7d026132b9c2ed955729df20987e2d738af67d5f748ef6b87f56fa82609e948e"
    else
      url "https://github.com/sean-stapleton-doyle/maketex/releases/download/v1.3.0/maketex-1.3.0-linux-x86_64.tar.gz"
      sha256 "0976aba7189863e56508d1f7caa5d3a725b8e3acf80a8328c0f7bd2a45574086"
    end
  end

  def install
    bin.install "bin/maketex"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/maketex --version")
  end
end
