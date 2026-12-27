# Written by docfuse's Release workflow. Changes here are overwritten.
class Docfuse < Formula
  desc "Simple Markdown documentation generator"
  homepage "https://github.com/lukeshay/docfuse"
  version "0.2.0"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/lukeshay/docfuse/releases/download/v0.2.0/docfuse-macos-arm64.tar.gz"
    sha256 "11f741d37da053b0ef55f9c48037abfb26443bdd34aae00fdc19962021f188e7"
  end

  on_linux do
    on_arm do
      url "https://github.com/lukeshay/docfuse/releases/download/v0.2.0/docfuse-linux-arm64.tar.gz"
      sha256 "d07485011ee70da03d462d915c96da122b2ac1eb8d458db7a485e59f2ed68b08"
    end
    on_intel do
      url "https://github.com/lukeshay/docfuse/releases/download/v0.2.0/docfuse-linux-x64.tar.gz"
      sha256 "07c9390141740bb1e79b64788e217b2822724c03d0b63536f86c2c07a7a08446"
    end
  end

  def install
    bin.install "docfuse"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/docfuse version")
  end
end
