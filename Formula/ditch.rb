# Homebrew Formula for ditch
#
# Copy to your tap as Formula/ditch.rb after release.
# Checksums are filled by `sastri release update` (scripts/update-packaging-checksums.sh is a fallback).
class Ditch < Formula
  desc "Delete regenerable build output from development projects."
  homepage "https://github.com/baoulo/ditch"
  version "0.3.0"
  license "MIT OR Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/baoulo/ditch/releases/download/v#{version}/ditch-v#{version}-macos-aarch64.tar.gz"
      sha256 "e6bcf7580347f1c2a3ae7abc297ff63b838b05e5a63e56f6538495d6151be938"
    end
    on_intel do
      url "https://github.com/baoulo/ditch/releases/download/v#{version}/ditch-v#{version}-macos-x86_64.tar.gz"
      sha256 "c2b2e762bb71a1ee678d217a092e2c2ec9d2e3397bc4877295cc5f376f41db6e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/baoulo/ditch/releases/download/v#{version}/ditch-v#{version}-linux-aarch64.tar.gz"
      sha256 "646943bc7fd731cf81757dce3dd19e560822f384a6150fd9fcdfab8c5bd8a3cb"
    end
    on_intel do
      url "https://github.com/baoulo/ditch/releases/download/v#{version}/ditch-v#{version}-linux-x86_64.tar.gz"
      sha256 "80672ef65fa4848954a7589ceecf6ca5cbf2326d5e0012477d3760aed4325490"
    end
  end

  def install
    bin.install "ditch"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ditch --version")
  end
end
