class PdfOxide < Formula
  desc "The fastest PDF toolkit — extract text, images, metadata, and more"
  homepage "https://github.com/yfedoseev/pdf_oxide"
  version "0.3.81"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/yfedoseev/pdf_oxide/releases/download/v0.3.81/pdf_oxide-macos-aarch64-0.3.81.tar.gz"
      sha256 "cdeae094b3398bd351e7523df67ecbce9efccea09671407872951ca4c86c5136"
    else
      url "https://github.com/yfedoseev/pdf_oxide/releases/download/v0.3.81/pdf_oxide-macos-x86_64-0.3.81.tar.gz"
      sha256 "d8e94b25f427bd64becec3dac307fff1cb054a0e9fa0b2e7b806302cfda4f920"
    end
  end

  on_linux do
    url "https://github.com/yfedoseev/pdf_oxide/releases/download/v0.3.81/pdf_oxide-linux-x86_64-musl-0.3.81.tar.gz"
    sha256 "f22051af882e38bde2de062b351aa9f52aea1f58882c6439c2a9ef148575c883"
  end

  def install
    bin.install "pdf-oxide"
    bin.install "pdf-oxide-mcp"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pdf-oxide --version")
  end
end
