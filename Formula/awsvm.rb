class Awsvm < Formula
  desc "Agent-friendly AWS configuration & environment manager with MCP server"
  homepage "https://github.com/raravena80/awsvm"
  url "https://github.com/raravena80/awsvm/archive/refs/tags/v1.4.0.tar.gz"
  sha256 "0c810fccaaf1fc0444b772ae1dc1503590bd43de1309cf27037949e28d01e1a3"
  license "Apache-2.0"

  depends_on "jq"

  def install
    prefix.install "bin", "libexec", "share", "completions"
  end

  test do
    assert_match "1.4.0", shell_output("#{bin}/awsvm --version")
  end
end
