class MimoPet < Formula
  desc "A little terminal companion made of expressive eyes: lo-fi music, focus time, games and breaks"
  homepage "https://github.com/thaleoo/mimo"
  version "0.1.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/thaleoo/mimo/releases/download/v0.1.0/mimo-pet-aarch64-apple-darwin.tar.xz"
      sha256 "b8aaef8f89acd75bc48ed90b115e5cf5a4314c0e5f5ac2d7581b14d9605607d2"
    end
    if Hardware::CPU.intel?
      url "https://github.com/thaleoo/mimo/releases/download/v0.1.0/mimo-pet-x86_64-apple-darwin.tar.xz"
      sha256 "ef391aca4e505b6fcd19f169147733f0f227f0ba0eec2619652b2b706740b658"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/thaleoo/mimo/releases/download/v0.1.0/mimo-pet-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "9a9dcade642a644f02cabd40e9f6026bd9cb278a4e0a867069a31aee4c1f5cd4"
    end
    if Hardware::CPU.intel?
      url "https://github.com/thaleoo/mimo/releases/download/v0.1.0/mimo-pet-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "404968413965898764144de9975cb3a9285cedafed2ef778e3e197167be9b419"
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
      bin.install "mimo"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "mimo"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "mimo"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "mimo"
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
