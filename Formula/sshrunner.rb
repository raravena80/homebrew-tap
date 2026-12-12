class Sshrunner < Formula
  desc "Agent-friendly parallel SSH command, script, and file runner with MCP server"
  homepage "https://github.com/raravena80/sshrunner"
  version "0.4.0"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/raravena80/sshrunner/releases/download/v0.4.0/sshrunner_0.4.0_darwin_arm64.tar.gz"
      sha256 "e2cd8175763e8e2495f29211fe192088e6d7eeddea9f1c27ff9424772a3180cc"
    else
      url "https://github.com/raravena80/sshrunner/releases/download/v0.4.0/sshrunner_0.4.0_darwin_amd64.tar.gz"
      sha256 "527282fbd4a0b45006f6c5233c1bc658039bd2bf519397f3a060fa1528a2bb83"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/raravena80/sshrunner/releases/download/v0.4.0/sshrunner_0.4.0_linux_arm64.tar.gz"
      sha256 "d72394633581d4f42aab84cbc8c6c445e9f1d18b2d2097f2ce89f47304639d33"
    else
      url "https://github.com/raravena80/sshrunner/releases/download/v0.4.0/sshrunner_0.4.0_linux_amd64.tar.gz"
      sha256 "0cf351bcb69ae1cf2a1e92536619d624576c72f02f566f8e9ae5643729df6259"
    end
  end

  def install
    bin.install "sshrunner"
  end

  test do
    assert_match "0.4.0", shell_output("#{bin}/sshrunner --version")
  end
end
