class Pji < Formula
  desc "A CLI for managing, finding, and opening Git repositories."
  homepage "https://github.com/zhanba/pji"
  version "0.4.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/zhanba/pji/releases/download/v0.4.0/pji-aarch64-apple-darwin.tar.xz"
      sha256 "cf732e3f1257a8b5d34c5a2cf7eb25c2438e812565485e7af8381cfb8afd5c60"
    end
    if Hardware::CPU.intel?
      url "https://github.com/zhanba/pji/releases/download/v0.4.0/pji-x86_64-apple-darwin.tar.xz"
      sha256 "354739ba53eeb4c5dc51d412b0f2862d03b9a241b4caefd0b05dee9ce6d6c1f3"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/zhanba/pji/releases/download/v0.4.0/pji-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "ca2065d3fde5a602f4ff19067e6bcbfad392a6a32685f981001767371de74139"
    end
    if Hardware::CPU.intel?
      url "https://github.com/zhanba/pji/releases/download/v0.4.0/pji-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "85cea8a4915670871361499cc4846bb2a21a42779242a0fdbf1842b01f024a6c"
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
