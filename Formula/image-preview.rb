class ImagePreview < Formula
  desc "Render low-fidelity image previews in the terminal using ANSI colors."
  homepage "https://github.com/rm-hull/image-preview"
  version "0.1.3"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/rm-hull/image-preview/releases/download/v0.1.3/image-preview-aarch64-apple-darwin.tar.xz"
      sha256 "fdf30492ac8d4c258e9ba3f6e9975a3f803ab17cedbcaaa595f66b9cfda7a518"
    end
    if Hardware::CPU.intel?
      url "https://github.com/rm-hull/image-preview/releases/download/v0.1.3/image-preview-x86_64-apple-darwin.tar.xz"
      sha256 "34da744edd7e4740ba33b3f27ff5ec4596828ae403fd9ea72a5f4f7e3e1aaec0"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/rm-hull/image-preview/releases/download/v0.1.3/image-preview-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "e4ee7e600312cb9d28905cf7bf76c9f5eb4de3dc42c543e503e4971de53b2323"
    end
    if Hardware::CPU.intel?
      url "https://github.com/rm-hull/image-preview/releases/download/v0.1.3/image-preview-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "2ab9aba5bba6c9ca84f2dad70ff021f75717d0122c1cb7554d983c60c6b1bd73"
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
