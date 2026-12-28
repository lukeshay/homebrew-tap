# Written by docfuse's Release workflow. Changes here are overwritten.
class Docfuse < Formula
  desc "Simple Markdown documentation generator"
  homepage "https://github.com/lukeshay/docfuse"
  version "0.4.0"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/lukeshay/docfuse/releases/download/v0.4.0/docfuse-macos-arm64.tar.gz"
    sha256 "ff14a9d291dc467860edc0d5bc1ecccd067afe8f69e0b80c3dc1216784047862"
  end

  on_linux do
    on_arm do
      url "https://github.com/lukeshay/docfuse/releases/download/v0.4.0/docfuse-linux-arm64.tar.gz"
      sha256 "11a24582b1ff9386a3d84727ab6aad91a263f3f255ed21ed7ffcd14ab18a0b0e"
    end
    on_intel do
      url "https://github.com/lukeshay/docfuse/releases/download/v0.4.0/docfuse-linux-x64.tar.gz"
      sha256 "0e38c4471c6d42935cfe75627e89840db1dceb6e63fe6619fe25c66aeabcd8c6"
    end
  end

  def install
    bin.install "docfuse"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/docfuse version")
  end
end
