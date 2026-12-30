class Mri < Formula
  desc "Zero-dependency GGUF and Safetensors checkpoint inspector and weight auditor"
  homepage "https://github.com/heves-si/mri"
  version "0.3.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/heves-si/mri/releases/download/v0.3.2/mri-macos-arm64.tar.gz"
      sha256 "e021bb22e6025aec2e0853b43eb01503c3672ca1b5f177a263f7bbc71fd379f3"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/heves-si/mri/releases/download/v0.3.2/mri-linux-x86_64.tar.gz"
      sha256 "bd319ef51c71f91985613b8641bb4248fa28226efbbdd2983fa6f5c2abd302d3"
    end
    on_arm do
      url "https://github.com/heves-si/mri/releases/download/v0.3.2/mri-linux-arm64.tar.gz"
      sha256 "68a58f8a47ed843ecaff0664a83062c3249c99a38a2ac522092a22202d968a9b"
    end
  end

  def install
    bin.install "mri"
  end

  test do
    assert_match "mri #{version}", shell_output("#{bin}/mri --version")
    assert_match "OK   /demo.safetensors", shell_output("#{bin}/mri demo")
  end
end
