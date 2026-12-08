class Pji < Formula
  desc "A CLI for managing, finding, and opening Git repositories."
  homepage "https://github.com/zhanba/pji"
  version "0.3.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/zhanba/pji/releases/download/v0.3.0/pji-aarch64-apple-darwin.tar.xz"
      sha256 "453c7714a2969205f4977672e7041a1dfd2e2ddcc6bfcd0ea6daeaea54c5d1d0"
    end
    if Hardware::CPU.intel?
      url "https://github.com/zhanba/pji/releases/download/v0.3.0/pji-x86_64-apple-darwin.tar.xz"
      sha256 "34dcd46570fe52bd213211279cc81fe74807f6c609d384dd655df6a2b4f185db"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/zhanba/pji/releases/download/v0.3.0/pji-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "e48389c25c48cb316480aeba0d9922a90298d67e22359801e408bd04fdb5d34e"
    end
    if Hardware::CPU.intel?
      url "https://github.com/zhanba/pji/releases/download/v0.3.0/pji-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "4359760886ff757589cf7b004b6d5a4a09523a06a5d1c78e030825fc580916d2"
    end
  end
  license "MIT"

  BINARY_ALIASES = {
    "aarch64-apple-darwin":      {},
    "aarch64-unknown-linux-gnu": {},
    "x86_64-apple-darwin":       {},
    "x86_64-pc-windows-gnu":     {},
    "x86_64-unknown-linux-gnu":  {},
  }.freeze

  def target_triple
    cpu = Hardware::CPU.arm? ? "aarch64" : "x86_64"
    os = OS.mac? ? "apple-darwin" : "unknown-linux-gnu"

    "#{cpu}-#{os}"
  end

  def install_binary_aliases!
    BINARY_ALIASES[target_triple.to_sym].each do |source, dests|
      dests.each do |dest|
        bin.install_symlink bin/source.to_s => dest
      end
    end
  end

  def install
    if OS.mac? && Hardware::CPU.arm?
      bin.install "pji"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "pji"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "pji"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "pji"
    end

    install_binary_aliases!

    # Homebrew will automatically install these, so we don't need to do that
    doc_files = Dir["README.*", "readme.*", "LICENSE", "LICENSE.*", "CHANGELOG.*"]
    leftover_contents = Dir["*"] - doc_files

    # Install any leftover files in pkgshare; these are probably config or
    # sample files.
    pkgshare.install(*leftover_contents) unless leftover_contents.empty?
  end
end
