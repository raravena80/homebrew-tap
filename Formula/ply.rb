class Ply < Formula
  desc "Lock-free Million-Agent Version Control System with CoW sandboxes, BLAKE3 CAS, and AST merging"
  homepage "https://github.com/raravena80/ply"
  version "0.5.0"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/raravena80/ply/releases/download/v0.5.0/ply-darwin-arm64.tar.gz"
      sha256 "68d574263bea03b39cde63301faee7f8b848d3ca92d4557578a181a4f5776cc1"
    else
      url "https://github.com/raravena80/ply/archive/refs/tags/v0.5.0.tar.gz"
      sha256 "1733478277cf554b72d571cebbe733b4bbebfc70a118346a383e3317104dcc16"
      depends_on "rust" => :build
    end
  end

  on_linux do
    url "https://github.com/raravena80/ply/archive/refs/tags/v0.5.0.tar.gz"
    sha256 "1733478277cf554b72d571cebbe733b4bbebfc70a118346a383e3317104dcc16"
    depends_on "rust" => :build
  end

  def install
    if File.exist?("ply") && !File.exist?("Cargo.toml")
      bin.install "ply"
    else
      system "cargo", "install", *std_cargo_args
    end
  end

  test do
    assert_match "Million-Agent", shell_output("#{bin}/ply --help")
  end
end
