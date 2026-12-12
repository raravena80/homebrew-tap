class Ferrium < Formula
  desc "Agent-native distributed KV storage system with Raft consensus and MCP server"
  homepage "https://github.com/raravena80/ferrium"
  url "https://github.com/raravena80/ferrium/archive/refs/tags/v0.3.0.tar.gz"
  version "0.3.0"
  license "Apache-2.0"
  head "https://github.com/raravena80/ferrium.git", branch: "main"

  depends_on "cmake" => :build
  depends_on "llvm" => :build
  depends_on "protobuf" => :build
  depends_on "rust" => :build

  def install
    system "cargo", "install", *std_cargo_args
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ferrium --version")
    assert_match "ferrium_get", shell_output("#{bin}/ferrium schema")
  end
end
