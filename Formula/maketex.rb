class Maketex < Formula
  desc "Modern, zero-config C++ replacement for latexmk"
  homepage "https://github.com/sean-stapleton-doyle/maketex"
  version "1.6.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/sean-stapleton-doyle/maketex/releases/download/v1.6.1/maketex-1.6.1-macos-arm64.tar.gz"
      sha256 "b18f4de93e8676bafb1abddffcde4328d24ac2e568667c50396b4be26ff25eb3"
    else
      url "https://github.com/sean-stapleton-doyle/maketex/releases/download/v1.6.1/maketex-1.6.1-macos-x86_64.tar.gz"
      sha256 "8ad5967fd08041ecb5673f34da52da520b0fe2ddfcb142ffadfd80244e06a8ba"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/sean-stapleton-doyle/maketex/releases/download/v1.6.1/maketex-1.6.1-linux-arm64.tar.gz"
      sha256 "e0e510c67e9f9399975d241c055ad4ad23b78aa559bcd8bf6cc964b036c3aa9d"
    else
      url "https://github.com/sean-stapleton-doyle/maketex/releases/download/v1.6.1/maketex-1.6.1-linux-x86_64.tar.gz"
      sha256 "520706a2240349ca211822370887b4b230e67aee2e7b99d19ed80e65e48bc8c8"
    end
  end

  def install
    bin.install "bin/maketex"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/maketex --version")
  end
end
