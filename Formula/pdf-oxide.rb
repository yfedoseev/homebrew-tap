class PdfOxide < Formula
  desc "The fastest PDF toolkit — extract text, images, metadata, and more"
  homepage "https://github.com/yfedoseev/pdf_oxide"
  version "0.3.82"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/yfedoseev/pdf_oxide/releases/download/v0.3.82/pdf_oxide-macos-aarch64-0.3.82.tar.gz"
      sha256 "01494f71413a7a614227b318c5368bf4471a91a960019c239addac0359b94288"
    else
      url "https://github.com/yfedoseev/pdf_oxide/releases/download/v0.3.82/pdf_oxide-macos-x86_64-0.3.82.tar.gz"
      sha256 "6479ba78e80ad7cfe5ea8ed44d93b6199ac6482a9848dd80ce5e38195f970d44"
    end
  end

  on_linux do
    url "https://github.com/yfedoseev/pdf_oxide/releases/download/v0.3.82/pdf_oxide-linux-x86_64-musl-0.3.82.tar.gz"
    sha256 "95fd799fbb57671d801c425a390a6b23e6e59a7af5670a71c3220a947223d2f8"
  end

  def install
    bin.install "pdf-oxide"
    bin.install "pdf-oxide-mcp"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pdf-oxide --version")
  end
end
