# Written by SuperFly-orchestrator's CI on each release: edits here are overwritten.
class Sfm < Formula
  desc "Deploys and manages SuperFly Engine containers"
  homepage "https://docs.superfly.tv/superfly-engine"
  version "4.6.1"

  on_macos do
    on_arm do
      url "https://github.com/SuperFlyTV/SuperFly-releases/releases/download/manager-v4.6.1/sfm-darwin-arm64"
      sha256 "f97225d9ae2a68143b5a21a6497cc0337035400931289c0529b1bd728ce01655"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/SuperFlyTV/SuperFly-releases/releases/download/manager-v4.6.1/sfm-linux-amd64"
      sha256 "33d98b8d3d1366c72028052a249c3bb3e99235f0ea42c992c5e5879e44f79dad"
    end
    on_arm do
      url "https://github.com/SuperFlyTV/SuperFly-releases/releases/download/manager-v4.6.1/sfm-linux-arm64"
      sha256 "49d53f486e18b0a363ecca1986c033786c6e51c439602c62daff2755a591e415"
    end
  end

  def install
    binary = Dir["sfm-*"].first
    chmod 0755, binary
    bin.install binary => "sfm"
  end

  test do
    system bin/"sfm", "--help"
  end
end
