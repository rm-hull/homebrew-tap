class ImagePreview < Formula
  desc "Render low-fidelity image previews in the terminal using ANSI colors."
  homepage "https://github.com/rm-hull/image-preview"
  version "0.1.1"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/rm-hull/image-preview/releases/download/v0.1.1/image-preview-aarch64-apple-darwin.tar.xz"
      sha256 "500fb51ab263f41a06d457712d768eca1b179b36b7d48fc8c2e5a3a9d91c650e"
    end
    if Hardware::CPU.intel?
      url "https://github.com/rm-hull/image-preview/releases/download/v0.1.1/image-preview-x86_64-apple-darwin.tar.xz"
      sha256 "984c06de93bb60ee0f8a25fdfd9a879f3c79c4b1f8152796bc0788141aa640fe"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/rm-hull/image-preview/releases/download/v0.1.1/image-preview-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "13a7cb48188c759bbfc7598a8b03ca2cf1cf103bbb1a7b22b1b0aac11b3ba999"
    end
    if Hardware::CPU.intel?
      url "https://github.com/rm-hull/image-preview/releases/download/v0.1.1/image-preview-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "b2ed589cea7ab43dbbaebd133fa57909d04920662d075935a518899783db0f39"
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
