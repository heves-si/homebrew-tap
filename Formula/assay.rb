class Assay < Formula
  desc "Zero-dependency SIMD inspector, filter, profiler, and auditor for data files"
  homepage "https://github.com/heves-si/assay"
  version "0.2.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/heves-si/assay/releases/download/v0.2.0/assay-macos-arm64.tar.gz"
      sha256 "9f04c50e5b503b3ef84de8c3c8852b049a4c5101cd4c98a9a507c15663fd58c7"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/heves-si/assay/releases/download/v0.2.0/assay-linux-x86_64.tar.gz"
      sha256 "f0be21e273c723867cc6e3ddddd73a4554c158e8eef0dfe4a0c4ead8fbc88c8a"
    end
    on_arm do
      url "https://github.com/heves-si/assay/releases/download/v0.2.0/assay-linux-arm64.tar.gz"
      sha256 "bf8efd84738d82c081a3fdb9735619497fc5abcf994eccb23e9e8f8c834693be"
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
