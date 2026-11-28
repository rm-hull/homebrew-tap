class ImagePreview < Formula
  desc "Render low-fidelity image previews in the terminal using ANSI colors."
  homepage "https://github.com/rm-hull/image-preview"
  version "0.1.2"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/rm-hull/image-preview/releases/download/v0.1.2/image-preview-aarch64-apple-darwin.tar.xz"
      sha256 "730c920c35b2818abca5540ca4cb7459291d67d58ab01b54fed913bfda999056"
    end
    if Hardware::CPU.intel?
      url "https://github.com/rm-hull/image-preview/releases/download/v0.1.2/image-preview-x86_64-apple-darwin.tar.xz"
      sha256 "4ab3369b831f9411abbdd721d29b52ca12fa8113d0bc859001c72260e49328b1"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/rm-hull/image-preview/releases/download/v0.1.2/image-preview-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "c9a7b7310035678fc8a846efb68bb513d5f9689185d3ee4574001a6f437bc346"
    end
    if Hardware::CPU.intel?
      url "https://github.com/rm-hull/image-preview/releases/download/v0.1.2/image-preview-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "6ec43b35ea61296c7317a680726afdd1aeb22e40c375e77f48d1c1b5a02560a7"
    end
  end
  license "MIT"

  BINARY_ALIASES = {
    "aarch64-apple-darwin":      {},
    "aarch64-unknown-linux-gnu": {},
    "x86_64-apple-darwin":       {},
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
      bin.install "image-preview"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "image-preview"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "image-preview"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "image-preview"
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
