class Bloodtype < Formula
  desc "Fast, standalone coding-agent harness in Blood with hardware-verified private models"
  homepage "https://thefreeintelligencecompany.github.io/bloodtype/"
  version "0.1.55"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/TheFreeIntelligenceCompany/bloodtype/releases/download/v0.1.55/bloodtype-0.1.55-darwin-arm64.tar.gz"
      sha256 "f03dcb42879e21c2134080a50210398e9ee05f81f17a6a71d1735592e60c36a2"
    end
  end

  def install
    bin.install "bloodtype"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bloodtype --version")
  end
end
