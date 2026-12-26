# Written by docfuse's Release workflow. Changes here are overwritten.
class Docfuse < Formula
  desc "Simple Markdown documentation generator"
  homepage "https://github.com/lukeshay/docfuse"
  version "0.1.0"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/lukeshay/docfuse/releases/download/v0.1.0/docfuse-macos-arm64.tar.gz"
    sha256 "57b3e6678352793c6ff734b0dce6d641f2dded4b4f7356d3c5b2c46d3f501ead"
  end

  on_linux do
    on_arm do
      url "https://github.com/lukeshay/docfuse/releases/download/v0.1.0/docfuse-linux-arm64.tar.gz"
      sha256 "a8825e0e7ad570f14e9c37768982643413cbd4102f277428ef8bcc52af76a947"
    end
    on_intel do
      url "https://github.com/lukeshay/docfuse/releases/download/v0.1.0/docfuse-linux-x64.tar.gz"
      sha256 "7b8bf77a32ee3967404bd6863b4fd663a24b0a614eb6387628508cdea7a9cce5"
    end
  end

  def install
    bin.install "docfuse"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/docfuse version")
  end
end
