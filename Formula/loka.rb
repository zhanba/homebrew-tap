class Loka < Formula
  desc "Loka command-line server for the mobile app"
  homepage "https://tryloka.dev"
  version "1.16.0"
  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/zhanba/loka/releases/download/cli/v1.16.0/cli-aarch64-apple-darwin.tar.xz"
    sha256 "66d089c7be633a9acdb2e52ebd0843445eef87f9b5804eb910f1eaca4bdc06a7"
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/zhanba/loka/releases/download/cli/v1.16.0/cli-aarch64-unknown-linux-musl.tar.xz"
      sha256 "d030c6bdc171c152e02ce0ef8df549a200c7e54b46e0033bafd6bcfe640de277"
    end
    if Hardware::CPU.intel?
      url "https://github.com/zhanba/loka/releases/download/cli/v1.16.0/cli-x86_64-unknown-linux-musl.tar.xz"
      sha256 "8ac5f968dd05362753cbff400daad6d097a3a18dcb1344544e8c15eb8d2fd7a2"
    end
  end
  license "MIT"

  BINARY_ALIASES = {
    "aarch64-apple-darwin":               {},
    "aarch64-unknown-linux-gnu":          {},
    "aarch64-unknown-linux-musl-dynamic": {},
    "aarch64-unknown-linux-musl-static":  {},
    "x86_64-pc-windows-gnu":              {},
    "x86_64-unknown-linux-gnu":           {},
    "x86_64-unknown-linux-musl-dynamic":  {},
    "x86_64-unknown-linux-musl-static":   {},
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
      bin.install "loka"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "loka"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "loka"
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
