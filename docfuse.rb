# Written by docfuse's Release workflow. Changes here are overwritten.
class Docfuse < Formula
  desc "Simple Markdown documentation generator"
  homepage "https://github.com/lukeshay/docfuse"
  version "0.3.0"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/lukeshay/docfuse/releases/download/v0.3.0/docfuse-macos-arm64.tar.gz"
    sha256 "f0ab8ca213ea28215cedc51284f84786f3892e9c5e76b28dd89300146e1440b2"
  end

  on_linux do
    on_arm do
      url "https://github.com/lukeshay/docfuse/releases/download/v0.3.0/docfuse-linux-arm64.tar.gz"
      sha256 "9b7290a4fefa35b3863a646dd7b1abd0c188ec2f9271bc5ff952010be5ce36e2"
    end
    on_intel do
      url "https://github.com/lukeshay/docfuse/releases/download/v0.3.0/docfuse-linux-x64.tar.gz"
      sha256 "fe9e047072f58accd00f664dd384319e6134d50fd3bd4f16ab3154bfe6ea6043"
    end
  end

  def install
    bin.install "docfuse"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/docfuse version")
  end
end
