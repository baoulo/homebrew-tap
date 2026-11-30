# Homebrew Formula for ditch
#
# Copy to your tap as Formula/ditch.rb after release.
# Checksums are filled by `sastri release update` (scripts/update-packaging-checksums.sh is a fallback).
class Ditch < Formula
  desc "Delete regenerable build output from development projects."
  homepage "https://github.com/baoulo/ditch"
  version "0.2.0"
  license "MIT OR Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/baoulo/ditch/releases/download/v#{version}/ditch-v#{version}-macos-aarch64.tar.gz"
      sha256 "c131177d74416caa18a3fefbba15f351756ccdc1b85b216070f45440082f4d34"
    end
    on_intel do
      url "https://github.com/baoulo/ditch/releases/download/v#{version}/ditch-v#{version}-macos-x86_64.tar.gz"
      sha256 "0be450e0b33969f3108c3077ed60e1a50b52db7a2f660b89a41b1a7604742668"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/baoulo/ditch/releases/download/v#{version}/ditch-v#{version}-linux-aarch64.tar.gz"
      sha256 "1e2d4d29c2104206e9d5c09156b606fa40d3a28677c2ad550dcb2c9d9f5f3cb8"
    end
    on_intel do
      url "https://github.com/baoulo/ditch/releases/download/v#{version}/ditch-v#{version}-linux-x86_64.tar.gz"
      sha256 "acbf4f375c2bf775f5cb2d5a558063ebcf26f619d6d53263ff2496e2d0253020"
    end
  end

  def install
    bin.install "ditch"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ditch --version")
  end
end
