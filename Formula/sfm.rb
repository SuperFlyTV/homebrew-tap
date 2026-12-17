# Written by SuperFly Manager's CI on each release: edits here are overwritten.
class Sfm < Formula
  desc "Deploys and manages SuperFly Engine containers"
  homepage "https://docs.superfly.tv/superfly-engine"
  version "5.0.1"

  on_macos do
    on_arm do
      url "https://github.com/SuperFlyTV/SuperFly-releases/releases/download/manager-v5.0.1/sfm-darwin-arm64"
      sha256 "bed5354127af0051df6b2e4253a6c0f8cf0a7bb7afb89747b5e28cd4bb659739"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/SuperFlyTV/SuperFly-releases/releases/download/manager-v5.0.1/sfm-linux-amd64"
      sha256 "684569e46e93b2257e863758ba10edf30b740845047cea1285369e7c389131a9"
    end
    on_arm do
      url "https://github.com/SuperFlyTV/SuperFly-releases/releases/download/manager-v5.0.1/sfm-linux-arm64"
      sha256 "6352962f3897ae1b59fb88bad4ef724bf79e82a62ed3afb3a280f237defc864b"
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
