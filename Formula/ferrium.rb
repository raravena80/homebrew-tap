class Ferrium < Formula
  desc "Agent-native distributed KV storage system with Raft consensus and MCP server"
  homepage "https://github.com/raravena80/ferrium"
  version "0.3.0"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/raravena80/ferrium/releases/download/v0.3.0/ferrium-macos-aarch64"
      sha256 "efc4834cfbb2566a2d7b81769fff895dc430be44033948fec42a7204f01fe8c8"
    else
      url "https://github.com/raravena80/ferrium/releases/download/v0.3.0/ferrium-macos-x86_64"
      sha256 "77f94dec39adffb9af4437a6c1c17170ede9b2f4d23a8bc03fa6fad9ee22de78"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/raravena80/ferrium/releases/download/v0.3.0/ferrium-linux-aarch64"
      sha256 "4fc7a39f28f078bf64aaa318e6d253f39df6fd21c70c1a78862d4f86c94bced9"
    else
      url "https://github.com/raravena80/ferrium/releases/download/v0.3.0/ferrium-linux-x86_64"
      sha256 "4880060f8d61559bc419b1264869942f0bb2ed6ce22890688bc91eaea6727e6c"
    end
  end

  def install
    binary = Dir["ferrium-*"].first || "ferrium"
    bin.install binary => "ferrium"
    bin.install_symlink "ferrium" => "ferrium-server"
  end

  test do
    assert_match "0.3.0", shell_output("#{bin}/ferrium --version")
    assert_match "ferrium_cas", shell_output("#{bin}/ferrium schema")
  end
end
