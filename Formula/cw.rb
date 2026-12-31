class Cw < Formula
  desc "Git worktree workspaces for a fleet of coding agents: one per session, a warm build folder, and every commit landed at once."
  homepage "https://github.com/tylerlaprade/cw"
  version "0.3.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/tylerlaprade/cw/releases/download/v0.3.0/cw-aarch64-apple-darwin.tar.xz"
      sha256 "e2755b4657c07fa6e452fa58a0fc7e5bb46fc99721c2eba2f5918ea5bc588ee0"
    end
    if Hardware::CPU.intel?
      url "https://github.com/tylerlaprade/cw/releases/download/v0.3.0/cw-x86_64-apple-darwin.tar.xz"
      sha256 "ea053d735d703fb63b031ed69e22196bde636fdc960077b6547a69d0e68f1d33"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/tylerlaprade/cw/releases/download/v0.3.0/cw-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "f5aecac2742bc42aa2afc1a5f79f1927f5ae37f25a1feb6358a88a1136fc5de0"
    end
    if Hardware::CPU.intel?
      url "https://github.com/tylerlaprade/cw/releases/download/v0.3.0/cw-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "938caadb404961b4a4337cfddf2b1847f37f1423013b582432e686ceb2857576"
    end
  end
  license "MIT"
  depends_on "git"

  BINARY_ALIASES = {
    "aarch64-apple-darwin": {},
    "aarch64-unknown-linux-gnu": {},
    "x86_64-apple-darwin": {},
    "x86_64-unknown-linux-gnu": {}
  }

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
      bin.install "cw"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "cw"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "cw"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "cw"
    end

    install_binary_aliases!

    doc_files = Dir["README.*", "readme.*", "LICENSE", "LICENSE.*", "CHANGELOG.*"]
    leftover_contents = Dir["*"] - doc_files

    pkgshare.install(*leftover_contents) unless leftover_contents.empty?
  end
end
