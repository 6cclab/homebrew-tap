# Written by the release workflow of 6cclab/gcp-local; edits here are overwritten.
class AwsLocal < Formula
  desc "AWS services on your machine, for development and tests"
  homepage "https://github.com/6cclab/gcp-local"
  version "0.1.0"

  on_macos do
    on_arm do
      url "https://github.com/6cclab/gcp-local/releases/download/v0.1.0/aws-local_darwin_arm64.tar.gz"
      sha256 "db1ca910ddcd655425e9e2923c414677db4785dad7a610b01ae9962498852bfe"
    end
    on_intel do
      url "https://github.com/6cclab/gcp-local/releases/download/v0.1.0/aws-local_darwin_amd64.tar.gz"
      sha256 "445bca678174c4706f88cafb1d310c82a6c22dedbaf1b9a85ca5536cf08d6bdb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/6cclab/gcp-local/releases/download/v0.1.0/aws-local_linux_arm64.tar.gz"
      sha256 "87a2eb6f63acc96fe43b035969b314990d6cc9550f8c03f5d6226aeec940e870"
    end
    on_intel do
      url "https://github.com/6cclab/gcp-local/releases/download/v0.1.0/aws-local_linux_amd64.tar.gz"
      sha256 "36b0e8dff4d265bc2d6d5f9f5a7a1c358522e2dd00b63a07251472a039abfd5e"
    end
  end

  def install
    bin.install "aws-local"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/aws-local --version")
  end
end
