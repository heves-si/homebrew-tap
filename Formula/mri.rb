class Mri < Formula
  desc "Zero-dependency GGUF and Safetensors checkpoint inspector and weight auditor"
  homepage "https://github.com/heves-si/mri"
  version "0.3.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/heves-si/mri/releases/download/v0.3.1/mri-macos-arm64.tar.gz"
      sha256 "bc4b70992c0b79e33c2f85586782609dcc616932dc861c8ad919aebd92611061"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/heves-si/mri/releases/download/v0.3.1/mri-linux-x86_64.tar.gz"
      sha256 "aa2ff500197d9aa25c1b319d526dfa1f9ad8f7853f4c8cd4c67ffe7732a13e62"
    end
    on_arm do
      url "https://github.com/heves-si/mri/releases/download/v0.3.1/mri-linux-arm64.tar.gz"
      sha256 "a58daea933ee3fe480efe1cb1d280cbb7ffc05d9b65d2250f0a4557dc34f3532"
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
