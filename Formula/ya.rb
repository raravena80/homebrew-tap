class Ya < Formula
  desc "Agent-friendly parallel SSH command runner and recursive SCP file copier with MCP server"
  homepage "https://github.com/raravena80/ya"
  version "0.3.0"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/raravena80/ya/releases/download/v0.3.0/ya_0.3.0_darwin_arm64.tar.gz"
      sha256 "581119afdfacc6e58ec95a4be3b6272f574f2b5c83937506dc68d4f4f40c7324"
    else
      url "https://github.com/raravena80/ya/releases/download/v0.3.0/ya_0.3.0_darwin_amd64.tar.gz"
      sha256 "9fbc19198e61294224e965ab580352c8f2be9b2abc5f5ae664b09834f15d3d36"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/raravena80/ya/releases/download/v0.3.0/ya_0.3.0_linux_arm64.tar.gz"
      sha256 "0824217d0236fac2aa583bd97921dcbf0b0b396055af2a76ddf1509c2e592299"
    else
      url "https://github.com/raravena80/ya/releases/download/v0.3.0/ya_0.3.0_linux_amd64.tar.gz"
      sha256 "60682832833351157553692cc3438e807da5ae4094eac081086e75343596f64a"
    end
  end

  def install
    bin.install "ya"
  end

  test do
    assert_match "0.3.0", shell_output("#{bin}/ya --version")
  end
end
