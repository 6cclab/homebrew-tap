# Written by the release workflow of 6cclab/stackyard; edits here are overwritten.
class Stackyard < Formula
  desc "Google Cloud, AWS and GitHub Actions on your machine, for development and tests"
  homepage "https://github.com/6cclab/stackyard"
  version "0.2.2"

  on_macos do
    on_arm do
      url "https://github.com/6cclab/stackyard/releases/download/v0.2.2/stackyard_darwin_arm64.tar.gz"
      sha256 "0c0a39a514fe2b19da2bc0a5d0bc1b9a2e6f3b7a322cdd8c1ea4930330ff5daa"
    end
    on_intel do
      url "https://github.com/6cclab/stackyard/releases/download/v0.2.2/stackyard_darwin_amd64.tar.gz"
      sha256 "025b1dfe213fad4a7c7ae9fa07605be61be78486796cb8c4c11cfca2bebf5a7c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/6cclab/stackyard/releases/download/v0.2.2/stackyard_linux_arm64.tar.gz"
      sha256 "80470714a3e9357e83349bb5d80f3de7046131145f916a93a8287c680992ac32"
    end
    on_intel do
      url "https://github.com/6cclab/stackyard/releases/download/v0.2.2/stackyard_linux_amd64.tar.gz"
      sha256 "2b7d710aff1e231cf8d81a64f08f930b2e2b9e31cf3ec88a93738d8a878b9c2c"
    end
  end

  def install
    bin.install "stackyard"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/stackyard --version")
  end
end
