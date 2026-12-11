class Awsvm < Formula
  desc "Agent-friendly AWS configuration & environment manager with MCP server"
  homepage "https://github.com/raravena80/awsvm"
  url "https://github.com/raravena80/awsvm/archive/refs/tags/v1.4.0.tar.gz"
  sha256 "a1fd7bdffa16dd7f6873ada0618d1ee2e5594a685627e44647926218d1bd1ef5"
  license "Apache-2.0"

  depends_on "jq"

  def install
    prefix.install "bin", "libexec", "share", "completions"
  end

  test do
    assert_match "1.4.0", shell_output("#{bin}/awsvm --version")
  end
end
