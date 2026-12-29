# Written by envfuse's Release workflow. Changes here are overwritten.
class Envfuse < Formula
  desc "Run any command with its secrets loaded as environment variables"
  homepage "https://github.com/lukeshay/envfuse"
  version "0.4.0"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/lukeshay/envfuse/releases/download/v0.4.0/envfuse-macos-arm64.tar.gz"
    sha256 "05825c5afe7b361fd93c39a95cb0ce08ec005f06d3ae48bda4946cbd5ee9229b"
  end

  on_linux do
    on_arm do
      url "https://github.com/lukeshay/envfuse/releases/download/v0.4.0/envfuse-linux-arm64.tar.gz"
      sha256 "e47742249524038f93e973085bf5c4d10497696219082415925fa25cd9ea0b48"
    end
    on_intel do
      url "https://github.com/lukeshay/envfuse/releases/download/v0.4.0/envfuse-linux-x64.tar.gz"
      sha256 "bca28a205c0b59854726579d947337afa26748b0055b2db129e0394d5a69cc55"
    end
  end

  def install
    bin.install "envfuse"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/envfuse version")
  end
end
