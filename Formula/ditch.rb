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
      sha256 "a316c7b0a6dcb2474ca8bc1d3ceb5f8c3ec6e38480c3e85b3559b748c35e8564"
    end
    on_intel do
      url "https://github.com/baoulo/ditch/releases/download/v#{version}/ditch-v#{version}-macos-x86_64.tar.gz"
      sha256 "34dc2d1ba4b987406f8318c41b7ff65726746f843a2d016fb392730df53feea5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/baoulo/ditch/releases/download/v#{version}/ditch-v#{version}-linux-aarch64.tar.gz"
      sha256 "c8354ac9068211684643269ba8ba95a0bfc062924139dbeb4c3548cc64e543be"
    end
    on_intel do
      url "https://github.com/baoulo/ditch/releases/download/v#{version}/ditch-v#{version}-linux-x86_64.tar.gz"
      sha256 "68a981345752fc94e68265ea1ac0919895b9fb6214f74153a0efca1cf6487712"
    end
  end

  def install
    bin.install "ditch"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ditch --version")
  end
end
