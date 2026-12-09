# Written by the release workflow of 6cclab/gcp-local; edits here are overwritten.
class GithubLocal < Formula
  desc "Run a repository's GitHub Actions workflows on your machine"
  homepage "https://github.com/6cclab/gcp-local"
  version "0.1.0"

  on_macos do
    on_arm do
      url "https://github.com/6cclab/gcp-local/releases/download/v0.1.0/github-local_darwin_arm64.tar.gz"
      sha256 "1ca74e704ce10ed22947e0dbac3b985e9f9be44441fdcf23935b33b1b7067430"
    end
    on_intel do
      url "https://github.com/6cclab/gcp-local/releases/download/v0.1.0/github-local_darwin_amd64.tar.gz"
      sha256 "e4e51c1b755db4f68608c6b6b694a1068ad7f6b7fae29e44c7c9eb79892672b8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/6cclab/gcp-local/releases/download/v0.1.0/github-local_linux_arm64.tar.gz"
      sha256 "44cd8ff22fc62b97cfefbdd40a30dd9004cfad1e9dd4bd8e3f481e2255f4f3b6"
    end
    on_intel do
      url "https://github.com/6cclab/gcp-local/releases/download/v0.1.0/github-local_linux_amd64.tar.gz"
      sha256 "34a49287bd9069fd242c9b8419ba3541c025ea1e4b130db61d0575d7f8fa7fdb"
    end
  end

  def install
    bin.install "github-local"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/github-local --version")
  end
end
