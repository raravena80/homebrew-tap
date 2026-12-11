class Sshrunner < Formula
  desc "Agent-friendly parallel SSH command, script, and file runner with MCP server"
  homepage "https://github.com/raravena80/sshrunner"
  version "0.3.0"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/raravena80/sshrunner/releases/download/v0.3.0/sshrunner_0.3.0_darwin_arm64.tar.gz"
      sha256 "0cfab0d3dae59e1f631667e89f4805b5e02ed138575eb221f20ea6050575381d"
    else
      url "https://github.com/raravena80/sshrunner/releases/download/v0.3.0/sshrunner_0.3.0_darwin_amd64.tar.gz"
      sha256 "fa6d7c2ca1afeb87521dc5879a6b13efbb45e840870937cedab6f9b514785d95"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/raravena80/sshrunner/releases/download/v0.3.0/sshrunner_0.3.0_linux_arm64.tar.gz"
      sha256 "f89f977a04a93e8346d5b292560e9d7f3cf1349b479576996cb2e54c53ef7a51"
    else
      url "https://github.com/raravena80/sshrunner/releases/download/v0.3.0/sshrunner_0.3.0_linux_amd64.tar.gz"
      sha256 "e41ed424e76631a414816a82c28a01f13f0e8727b3815b04a35e51987beedd1c"
    end
  end

  def install
    bin.install "sshrunner"
  end

  test do
    assert_match "0.3.0", shell_output("#{bin}/sshrunner --version")
  end
end
