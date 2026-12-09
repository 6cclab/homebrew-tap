# Written by the release workflow of 6cclab/gcp-local; edits here are overwritten.
class GcpLocal < Formula
  desc "Google Cloud services on your machine, for development and tests"
  homepage "https://github.com/6cclab/gcp-local"
  version "0.1.0"

  on_macos do
    on_arm do
      url "https://github.com/6cclab/gcp-local/releases/download/v0.1.0/gcp-local_darwin_arm64.tar.gz"
      sha256 "c9f6f4bf083ac0d2e7c0c36f773280931798978a142d7bffc026564b5e6f924e"
    end
    on_intel do
      url "https://github.com/6cclab/gcp-local/releases/download/v0.1.0/gcp-local_darwin_amd64.tar.gz"
      sha256 "9105c45b9f376ef343ecf6a7debdc11a254eaf27597f7a914943ec2f113d8851"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/6cclab/gcp-local/releases/download/v0.1.0/gcp-local_linux_arm64.tar.gz"
      sha256 "acfd323af3fcb94ce4d146b9036412953b109d0c182aab64918d0a7f1b304057"
    end
    on_intel do
      url "https://github.com/6cclab/gcp-local/releases/download/v0.1.0/gcp-local_linux_amd64.tar.gz"
      sha256 "78b1988cdd5763aea1a28fd8e5c437289baf639012b8148f0a75fbccaf9e0f39"
    end
  end

  def install
    bin.install "gcp-local"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/gcp-local --version")
  end
end
