# Written by envfuse's Release workflow. Changes here are overwritten.
class Envfuse < Formula
  desc "Run any command with its secrets loaded as environment variables"
  homepage "https://github.com/lukeshay/envfuse"
  version "0.3.0"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/lukeshay/envfuse/releases/download/v0.3.0/envfuse-macos-arm64.tar.gz"
    sha256 "86429e211f420f428d92509e336f726a2a8f686d8693b8218e62fad9ca86d809"
  end

  on_linux do
    on_arm do
      url "https://github.com/lukeshay/envfuse/releases/download/v0.3.0/envfuse-linux-arm64.tar.gz"
      sha256 "7af1800dd8b3833f46ad185980c58444d0f99dd089ee55b20e1ec5212cb8ee49"
    end
    on_intel do
      url "https://github.com/lukeshay/envfuse/releases/download/v0.3.0/envfuse-linux-x64.tar.gz"
      sha256 "2e995e7b37391abfc98f2084edf323127c32d11e8939eeb4ae26a437c7054b07"
    end
  end

  def install
    bin.install "envfuse"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/envfuse version")
  end
end
