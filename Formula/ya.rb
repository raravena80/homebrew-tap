class Ya < Formula
  desc "Agent-friendly parallel SSH command runner and recursive SCP file copier with MCP server"
  homepage "https://github.com/raravena80/ya"
  version "0.4.0"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/raravena80/ya/releases/download/v0.4.0/ya_0.4.0_darwin_arm64.tar.gz"
      sha256 "7ec1ced1ca876fa498f7f63e5e7c566f8aabc6562c9ec80cafa01e0c0887cb16"
    else
      url "https://github.com/raravena80/ya/releases/download/v0.4.0/ya_0.4.0_darwin_amd64.tar.gz"
      sha256 "dcfc52771de0e3f36394ab9052729ddfbd1b399c9c316fcebbfe9e3b9a49b4e4"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/raravena80/ya/releases/download/v0.4.0/ya_0.4.0_linux_arm64.tar.gz"
      sha256 "8120be9fab34dfd1bbb05674b412c7448227f408e56cd7f59f14f081717d799e"
    else
      url "https://github.com/raravena80/ya/releases/download/v0.4.0/ya_0.4.0_linux_amd64.tar.gz"
      sha256 "4ccd4e705e6182c710da5a204de31e285dd5debc3c1f6c466bc2d16219674a85"
    end
  end

  def install
    bin.install "ya"
  end

  test do
    assert_match "0.4.0", shell_output("#{bin}/ya --version")
  end
end
