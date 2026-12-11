class Maketex < Formula
  desc "Modern, zero-config C++ replacement for latexmk"
  homepage "https://github.com/sean-stapleton-doyle/maketex"
  version "1.5.2"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/sean-stapleton-doyle/maketex/releases/download/v1.5.2/maketex-1.5.2-macos-arm64.tar.gz"
      sha256 "1f97f58b45c8084b77558739cc5aa41577fc1e495f9f2e937246329b5345539b"
    else
      url "https://github.com/sean-stapleton-doyle/maketex/releases/download/v1.5.2/maketex-1.5.2-macos-x86_64.tar.gz"
      sha256 "e3a2047c0474d142d87497dfe056322024e0cece8bb5c54e7f78f0357c64155c"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/sean-stapleton-doyle/maketex/releases/download/v1.5.2/maketex-1.5.2-linux-arm64.tar.gz"
      sha256 "4751d17831ec351b7eeb845ea3eab0800061e68f24a99b68ee9d9e7bee93679e"
    else
      url "https://github.com/sean-stapleton-doyle/maketex/releases/download/v1.5.2/maketex-1.5.2-linux-x86_64.tar.gz"
      sha256 "d28d068c150b153b64f4e9eae04a8a2d65b878716f170ae85b1b7a773fe173dc"
    end
  end

  def install
    bin.install "bin/maketex"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/maketex --version")
  end
end
