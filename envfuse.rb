# Written by envfuse's Release workflow. Changes here are overwritten.
class Envfuse < Formula
  desc "Run any command with its secrets loaded as environment variables"
  homepage "https://github.com/lukeshay/envfuse"
  version "0.2.0"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/lukeshay/envfuse/releases/download/v0.2.0/envfuse-macos-arm64.tar.gz"
    sha256 "c1d0094cceb5489108f5342a6ac396f9a481130c00661267fec8110ea6bed8ad"
  end

  on_linux do
    on_arm do
      url "https://github.com/lukeshay/envfuse/releases/download/v0.2.0/envfuse-linux-arm64.tar.gz"
      sha256 "f6a0a5f28021609f8ea6549970d3fd9edebcf12c7514878135d55eaa07a421f6"
    end
    on_intel do
      url "https://github.com/lukeshay/envfuse/releases/download/v0.2.0/envfuse-linux-x64.tar.gz"
      sha256 "bcacdb98d37a29121d39f23663af9f5a5e64810219abd4f7d168004cc504dd3c"
    end
  end

  def install
    bin.install "envfuse"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/envfuse version")
  end
end
