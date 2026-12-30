class Assay < Formula
  desc "Zero-dependency SIMD inspector, filter, profiler, and auditor for data files"
  homepage "https://github.com/heves-si/assay"
  version "0.3.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/heves-si/assay/releases/download/v0.3.0/assay-macos-arm64.tar.gz"
      sha256 "f5c5e855899354d5f1e20e3e68b0d0cb4494da2d75d8324af9e66bc504cdecb0"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/heves-si/assay/releases/download/v0.3.0/assay-linux-x86_64.tar.gz"
      sha256 "93e568603d58c2ed04ffea7c7d62ac797d2477c3fd6ed104f3b781527ffb2971"
    end
    on_arm do
      url "https://github.com/heves-si/assay/releases/download/v0.3.0/assay-linux-arm64.tar.gz"
      sha256 "4d62ffe06473e5f9146f4d4de72b29acd99af41a36ae7111800dd379459f4409"
    end
  end

  def install
    bin.install "assay"
  end

  test do
    assert_match "assay #{version}", shell_output("#{bin}/assay --version")
    assert_match "ISSUES FOUND", shell_output("#{bin}/assay demo")
  end
end
