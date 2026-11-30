class Verso < Formula
  desc "High-density copy-on-write OS sandbox engine for AI coding agents"
  homepage "https://github.com/TheFreeIntelligenceCompany/verso"
  version "0.1.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/TheFreeIntelligenceCompany/verso/releases/download/v0.1.1/verso-v0.1.1-aarch64-apple-darwin.tar.gz"
      sha256 "b9e4f72438ed5e0bdb54cec27e2efa816c77f30db7fa79f9c3fac4e8d6261fe7"
    else
      odie "Prebuilt macOS binaries target Apple Silicon (arm64). Install from source with `cargo install verso-cli`."
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/TheFreeIntelligenceCompany/verso/releases/download/v0.1.1/verso-v0.1.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "e6395b30419e6ab4cdb4546d28f9d6a97382a0cd952bb2c846471c9c78b8c605"
    elsif Hardware::CPU.arm?
      url "https://github.com/TheFreeIntelligenceCompany/verso/releases/download/v0.1.1/verso-v0.1.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "5719cf8bc3b0578efa437110c7cf24250e58b2a3c6039bfa721dbb24fb82af69"
    end
  end

  def install
    bin.install "verso"
    bin.install "verso-worker"
    doc.install "README.md", "LICENSE" if File.exist?("README.md")
  end

  test do
    assert_match "verso #{version}", shell_output("#{bin}/verso --version")
    assert_match "verso-worker #{version}", shell_output("#{bin}/verso-worker --version")
  end
end
