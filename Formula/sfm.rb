# Written by SuperFly-orchestrator's CI on each release: edits here are overwritten.
class Sfm < Formula
  desc "Deploys and manages SuperFly Engine containers"
  homepage "https://docs.superfly.tv/superfly-engine"
  version "4.8.0"

  on_macos do
    on_arm do
      url "https://github.com/SuperFlyTV/SuperFly-releases/releases/download/manager-v4.8.0/sfm-darwin-arm64"
      sha256 "4e1b1e68ec1cff1cf5a56ccb9b132e25f9fc9ae194369c48a75010f9da066d3a"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/SuperFlyTV/SuperFly-releases/releases/download/manager-v4.8.0/sfm-linux-amd64"
      sha256 "46a342b29c6c03e7f149eb2ecca355b994cbd59d2fdecf8e10e05c50f8a8356d"
    end
    on_arm do
      url "https://github.com/SuperFlyTV/SuperFly-releases/releases/download/manager-v4.8.0/sfm-linux-arm64"
      sha256 "4d2d3c08142632654c0df2223c068dd64fe02aaf38c564f887385477d925f07e"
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
