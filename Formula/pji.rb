class Pji < Formula
  desc "A CLI for managing, finding, and opening Git repositories."
  homepage "https://github.com/zhanba/pji"
  version "0.4.1"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/zhanba/pji/releases/download/v0.4.1/pji-aarch64-apple-darwin.tar.xz"
      sha256 "db40ee222af75747231a70d7a89cb8f750162f57d4ab9a1d1dd7c71572a2dc41"
    end
    if Hardware::CPU.intel?
      url "https://github.com/zhanba/pji/releases/download/v0.4.1/pji-x86_64-apple-darwin.tar.xz"
      sha256 "22d72c07aacce61c1904da2f124ea99c516cd61a0bd790cdabc4adc07babb845"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/zhanba/pji/releases/download/v0.4.1/pji-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "8b2346f76013eb26d94131247a0366f7702d4e7db4f699dc469b88edbaaae77a"
    end
    if Hardware::CPU.intel?
      url "https://github.com/zhanba/pji/releases/download/v0.4.1/pji-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "3d65035c93d110c66f4da40372410deb10ba9afd32b796705afb122880cbf649"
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
