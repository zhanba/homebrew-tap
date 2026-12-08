class Loka < Formula
  desc "Loka command-line server for the mobile app"
  homepage "https://tryloka.dev"
  version "1.16.1"
  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/zhanba/loka/releases/download/cli/v1.16.1/cli-aarch64-apple-darwin.tar.xz"
    sha256 "cadd250f45c09d7a2b110e894d9b2cd7ecd55d72b015dac1ed1bd8aab674682f"
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/zhanba/loka/releases/download/cli/v1.16.1/cli-aarch64-unknown-linux-musl.tar.xz"
      sha256 "75456be704eaf6fd31c7b1af845930743635ceb287a582623a9bd680c3ef704a"
    end
    if Hardware::CPU.intel?
      url "https://github.com/zhanba/loka/releases/download/cli/v1.16.1/cli-x86_64-unknown-linux-musl.tar.xz"
      sha256 "417565c5d0703276fb13b9610fb6886a1daef4c2da3c9fe1c766212c116d3bae"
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
