# Written by the release workflow of 6cclab/stackyard; edits here are overwritten.
class Stackyard < Formula
  desc "Google Cloud, AWS and GitHub Actions on your machine, for development and tests"
  homepage "https://github.com/6cclab/stackyard"
  version "0.2.1"

  on_macos do
    on_arm do
      url "https://github.com/6cclab/stackyard/releases/download/v0.2.1/stackyard_darwin_arm64.tar.gz"
      sha256 "4b337d3f79635553baa7b72f34967e9ea0b6e993aa54c50c81996e51b7c7df39"
    end
    on_intel do
      url "https://github.com/6cclab/stackyard/releases/download/v0.2.1/stackyard_darwin_amd64.tar.gz"
      sha256 "8b4dbdeedd06c8c869c48466f0508d3487a74bdbb729db40572837949942ca22"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/6cclab/stackyard/releases/download/v0.2.1/stackyard_linux_arm64.tar.gz"
      sha256 "b03c5378caa5159bda06f92db356045d0bebe5100767e88881ed96e528110bcb"
    end
    on_intel do
      url "https://github.com/6cclab/stackyard/releases/download/v0.2.1/stackyard_linux_amd64.tar.gz"
      sha256 "d3b9d7fc1d397240a29ab76fc62f22fabc9251fa3eced57467014ad6add52c27"
    end
  end

  def install
    bin.install "stackyard"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/stackyard --version")
  end
end
