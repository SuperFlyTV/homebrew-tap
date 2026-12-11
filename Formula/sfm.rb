# Written by SuperFly-orchestrator's CI on each release: edits here are overwritten.
class Sfm < Formula
  desc "Deploys and manages SuperFly Engine containers"
  homepage "https://docs.superfly.tv/superfly-engine"
  version "4.7.0"

  on_macos do
    on_arm do
      url "https://github.com/SuperFlyTV/SuperFly-releases/releases/download/manager-v4.7.0/sfm-darwin-arm64"
      sha256 "5c19b5203b16ac0fcebae61150e124abb8b8e4a9b9ab8d18ec60b264355825c6"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/SuperFlyTV/SuperFly-releases/releases/download/manager-v4.7.0/sfm-linux-amd64"
      sha256 "8356f39f5c954ad1a3b3eb44e4809100a803dbaf6503a4e580ba53afa6509cb7"
    end
    on_arm do
      url "https://github.com/SuperFlyTV/SuperFly-releases/releases/download/manager-v4.7.0/sfm-linux-arm64"
      sha256 "c97775bac0e2e0e7faebdf33586152aa0d5dfe169b72ff2d2f45518b5ffa1d67"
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
