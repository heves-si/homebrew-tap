class Mri < Formula
  desc "Zero-dependency GGUF and Safetensors checkpoint inspector and weight auditor"
  homepage "https://github.com/heves-si/mri"
  version "0.3.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/heves-si/mri/releases/download/v0.3.0/mri-macos-arm64.tar.gz"
      sha256 "3f2547ce6395671a94e2d6f517b56d9dc8590b64f32e0404a77031aa8f5b35ac"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/heves-si/mri/releases/download/v0.3.0/mri-linux-x86_64.tar.gz"
      sha256 "6944e51799b9be3f8988c3bd1cbcdbef9e3601bcfc514672382ae1da72ae0eea"
    end
    on_arm do
      url "https://github.com/heves-si/mri/releases/download/v0.3.0/mri-linux-arm64.tar.gz"
      sha256 "79cfcc3184edafd5cb9a920f0ca5e142f08b42258d91dab07c8cd0f22799b3c6"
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
