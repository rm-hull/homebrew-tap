class ImagePreview < Formula
  desc "Render low-fidelity image previews in the terminal using ANSI colors."
  homepage "https://github.com/rm-hull/image-preview"
  version "0.1.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/rm-hull/image-preview/releases/download/v0.1.0/image-preview-aarch64-apple-darwin.tar.xz"
      sha256 "19e2b0ac7f87626e41ac2fbfd6af7ee788e7956eaf189e67a4ff94316480fa2e"
    end
    if Hardware::CPU.intel?
      url "https://github.com/rm-hull/image-preview/releases/download/v0.1.0/image-preview-x86_64-apple-darwin.tar.xz"
      sha256 "040a19632659ca6f5c193c5a0f5bc30e85c46b2be09f34498e6e99e7ba757c24"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/rm-hull/image-preview/releases/download/v0.1.0/image-preview-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "b3f5b769cdc968b26d45214a559cbdaad685fb8ebce24a4c8fb879a43917d158"
    end
    if Hardware::CPU.intel?
      url "https://github.com/rm-hull/image-preview/releases/download/v0.1.0/image-preview-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "e4d66475163cc8afea39390b8df6cca1b8ee963a2109c4c801b79b8ce4b2eb3b"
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
