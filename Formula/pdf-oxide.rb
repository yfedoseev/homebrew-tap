class PdfOxide < Formula
  desc "The fastest PDF toolkit — extract text, images, metadata, and more"
  homepage "https://github.com/yfedoseev/pdf_oxide"
  version "0.3.80"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/yfedoseev/pdf_oxide/releases/download/v0.3.80/pdf_oxide-macos-aarch64-0.3.80.tar.gz"
      sha256 "ec881f90aed3a6e84e468d3ed49af2c3a9b63de177ed100b975609afcc1bc68a"
    else
      url "https://github.com/yfedoseev/pdf_oxide/releases/download/v0.3.80/pdf_oxide-macos-x86_64-0.3.80.tar.gz"
      sha256 "2db16f1707f8466e1339dc2026767ad34aeb834a884272915f25521ceba964f9"
    end
  end

  on_linux do
    url "https://github.com/yfedoseev/pdf_oxide/releases/download/v0.3.80/pdf_oxide-linux-x86_64-musl-0.3.80.tar.gz"
    sha256 "5a22d590e2b86198a2de87d33579e89d4eb6ae79fa9a77afaf6af927bad3cf9a"
  end

  def install
    bin.install "pdf-oxide"
    bin.install "pdf-oxide-mcp"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pdf-oxide --version")
  end
end
