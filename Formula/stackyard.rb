# Written by the release workflow of 6cclab/stackyard; edits here are overwritten.
class Stackyard < Formula
  desc "Google Cloud, AWS and GitHub Actions on your machine, for development and tests"
  homepage "https://github.com/6cclab/stackyard"
  version "0.2.0"

  on_macos do
    on_arm do
      url "https://github.com/6cclab/stackyard/releases/download/v0.2.0/stackyard_darwin_arm64.tar.gz"
      sha256 "7ff39a2bbaaaa524828a47be14d43da045dccd7fadab66ddec8ce9ba8bf18b29"
    end
    on_intel do
      url "https://github.com/6cclab/stackyard/releases/download/v0.2.0/stackyard_darwin_amd64.tar.gz"
      sha256 "d9caf69f7aff9ee8521edf4185bd1754e77909e0124df59f0b458269b38cd902"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/6cclab/stackyard/releases/download/v0.2.0/stackyard_linux_arm64.tar.gz"
      sha256 "0d90ac0be91ef42dd7167f9f39b000f8278db57b103f2c07e7a87a4e8e312c8e"
    end
    on_intel do
      url "https://github.com/6cclab/stackyard/releases/download/v0.2.0/stackyard_linux_amd64.tar.gz"
      sha256 "572ffb81037f9d666388dd82a09e6fc1d87e993c827d7e45da8d11841a300dff"
    end
  end

  def install
    bin.install "stackyard"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/stackyard --version")
  end
end
