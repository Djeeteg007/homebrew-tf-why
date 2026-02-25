class TfWhy < Formula
  desc "Explain Terraform plan changes in human language with risk scoring"
  homepage "https://github.com/djeeteg007/tf-why"
  version "0.2.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/djeeteg007/tf-why/releases/download/v#{version}/tf-why_#{version}_darwin_arm64.tar.gz"
      sha256 "da5dcf885ef4806c4e0df6e27bd701fc1420d796fc98493ec61ccfd7ef32ff10"
    end
    on_intel do
      url "https://github.com/djeeteg007/tf-why/releases/download/v#{version}/tf-why_#{version}_darwin_amd64.tar.gz"
      sha256 "aec488fa0b199c00863bc0b2e3427696145c8042ad4cef769e8b7db55398003f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/djeeteg007/tf-why/releases/download/v#{version}/tf-why_#{version}_linux_arm64.tar.gz"
      sha256 "c5b4a8b3e92a6fdaab9c7463f8f1524afd1d58f3dd5e03592659aeffc2586781"
    end
    on_intel do
      url "https://github.com/djeeteg007/tf-why/releases/download/v#{version}/tf-why_#{version}_linux_amd64.tar.gz"
      sha256 "2097dc3339b1d33676fe39982cc90805f84d3d30dee73b84c49dfc9c9d4169eb"
    end
  end

  def install
    bin.install "tf-why"
  end

  test do
    # Verify the binary runs
    assert_match "tf-why", shell_output("#{bin}/tf-why --version")
  end
end

# ──────────────────────────────────────────────────
# HOW TO UPDATE THIS FORMULA AFTER A RELEASE
# ──────────────────────────────────────────────────
#
# 1. Create a GitHub release (e.g., v0.2.0):
#      git tag v0.2.0 && git push origin v0.2.0
#      goreleaser release --clean
#
# 2. Download the checksums.txt from the release assets.
#
# 3. Replace the version string above.
#
# 4. Replace each PLACEHOLDER_SHA256_* with the corresponding
#    SHA256 from checksums.txt. For example:
#      sha256sum tf-why_0.2.0_darwin_arm64.tar.gz
#
# 5. Commit and push the formula to the homebrew-tf-why tap repo.
#
# Users install with:
#   brew tap djeeteg007/tf-why https://github.com/djeeteg007/homebrew-tf-why
#   brew install tf-why
# ──────────────────────────────────────────────────
