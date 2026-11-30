class TypoCode < Formula
  desc "Fast, standalone Rust coding-agent harness (Pi 1.0.0 compatible)"
  homepage "https://github.com/TheFreeIntelligenceCompany/typo"
  version "0.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/TheFreeIntelligenceCompany/typo/releases/download/v0.1.0/typo-0.1.0-aarch64-apple-darwin.tar.gz"
      sha256 "fba2b9815c88f7252a18accab95e76f3d82abe2640e020e244c4e9c9b9712de2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/TheFreeIntelligenceCompany/typo/releases/download/v0.1.0/typo-0.1.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "e0f0b23f8816332c2869e5a1a65769d1a86402e8816f25dc23564222629133b7"
    end
    on_intel do
      url "https://github.com/TheFreeIntelligenceCompany/typo/releases/download/v0.1.0/typo-0.1.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "9c50bc0bc5b829b0927d6c549ce89c6c3a4e50c0bc383e33b796d232af4e7b7a"
    end
  end

  def install
    libexec.install Dir["*"]
    bin.install_symlink libexec/"bin/typo"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/typo --version").strip
  end
end
