class Bloodtype < Formula
  desc "Fast, standalone coding-agent harness in Blood with hardware-verified private models"
  homepage "https://thefreeintelligencecompany.github.io/bloodtype/"
  version "0.1.56"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/TheFreeIntelligenceCompany/bloodtype/releases/download/v0.1.56/bloodtype-0.1.56-darwin-arm64.tar.gz"
      sha256 "2ce0fa0a1ad3eb9fae742f268d101700162ce841aeee3224d1b9369b3f2aceea"
    end
  end

  def install
    bin.install "bloodtype"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bloodtype --version")
  end
end
