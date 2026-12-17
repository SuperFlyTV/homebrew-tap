# Written by SuperFly-orchestrator's CI on each release: edits here are overwritten.
class Sfm < Formula
  desc "Deploys and manages SuperFly Engine containers"
  homepage "https://docs.superfly.tv/superfly-engine"
  version "5.0.0"

  on_macos do
    on_arm do
      url "https://github.com/SuperFlyTV/SuperFly-releases/releases/download/manager-v5.0.0/sfm-darwin-arm64"
      sha256 "b8100a389d8b8a98dc7a4a103d23f184b62854c325dd1f8815725f8227a5bc61"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/SuperFlyTV/SuperFly-releases/releases/download/manager-v5.0.0/sfm-linux-amd64"
      sha256 "ede692ea0089facceab3cdc4317f93827c4736aa8e66a807f21ff8201a4fb4b2"
    end
    on_arm do
      url "https://github.com/SuperFlyTV/SuperFly-releases/releases/download/manager-v5.0.0/sfm-linux-arm64"
      sha256 "b3e05717c85664a5958c68058f1faa4adc938f31fd0f49ee2ea26ed4be11896c"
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
