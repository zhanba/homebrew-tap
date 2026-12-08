class Pji < Formula
  desc "A CLI for managing, finding, and opening Git repositories."
  homepage "https://github.com/zhanba/pji"
  version "0.3.1"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/zhanba/pji/releases/download/v0.3.1/pji-aarch64-apple-darwin.tar.xz"
      sha256 "6d5027e6117cdf77e38de4b511b647eb025f1632053d41db9ce5bf36654599c9"
    end
    if Hardware::CPU.intel?
      url "https://github.com/zhanba/pji/releases/download/v0.3.1/pji-x86_64-apple-darwin.tar.xz"
      sha256 "b66c604b25703d4490f41e1d34abf5da3e612936f03d2f76c1f71a0e28153a89"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/zhanba/pji/releases/download/v0.3.1/pji-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "631df0571b775ddf03cfba94f0a1227c0eddddbc26c44ada63bdaf2798914f0e"
    end
    if Hardware::CPU.intel?
      url "https://github.com/zhanba/pji/releases/download/v0.3.1/pji-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "972541c324e7f3d5a975737e1f8876ba1fb6b0b1853637e768ccf375cdaf7334"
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
