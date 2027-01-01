class Cw < Formula
  desc "Git worktree workspaces for a fleet of coding agents: one per session, a warm build folder, and every commit landed at once."
  homepage "https://github.com/tylerlaprade/cw"
  version "0.4.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/tylerlaprade/cw/releases/download/v0.4.0/cw-aarch64-apple-darwin.tar.xz"
      sha256 "c3317f781506d1fe6990b1eb4fb2a51726834d2e72a8e321493aeed1415b080e"
    end
    if Hardware::CPU.intel?
      url "https://github.com/tylerlaprade/cw/releases/download/v0.4.0/cw-x86_64-apple-darwin.tar.xz"
      sha256 "e1017b45ef40c0887eb394bacc4ed291d99a90e67c361d75f009c3dd1b13152b"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/tylerlaprade/cw/releases/download/v0.4.0/cw-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "98d64259fe6efb3edaa4e798cbafb787519c603979eba6eae25f623a8fedc0bb"
    end
    if Hardware::CPU.intel?
      url "https://github.com/tylerlaprade/cw/releases/download/v0.4.0/cw-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "e917d32934b1dab7a061f3788de2573c850737521e3263141d48b329c057a289"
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
