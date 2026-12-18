# Rendered by scripts/render-formula.sh from a release's SHA256SUMS.
# Do not edit the generated execlock.rb by hand.
class Execlock < Formula
  desc "Pin and guard the files AI coding agents and IDEs execute automatically"
  homepage "https://github.com/gkganesh12/execlock"
  license "Apache-2.0"

  on_macos do
    on_intel do
      url "https://github.com/gkganesh12/execlock/releases/download/v0.5.0/execlock-x86_64-apple-darwin.tar.gz"
      sha256 "fbc550ea1df7b0f0c63b4967202d2d8b1bfec8ec123190644e854d07921f7c33"
    end
    on_arm do
      url "https://github.com/gkganesh12/execlock/releases/download/v0.5.0/execlock-aarch64-apple-darwin.tar.gz"
      sha256 "6b9d78f2bbb722e19408dcb5ac2d410bca5dc2e0537fcbcf531f9f4885176211"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/gkganesh12/execlock/releases/download/v0.5.0/execlock-x86_64-unknown-linux-musl.tar.gz"
      sha256 "65d52abb6ff886132ff540905641a8f31ece8db286326d3f073194e3886fa4ab"
    end
    on_arm do
      url "https://github.com/gkganesh12/execlock/releases/download/v0.5.0/execlock-aarch64-unknown-linux-musl.tar.gz"
      sha256 "39ad9f19bca4f925fec8f05a35b98cb917ebef8cf836c5f6d675936c5242ac92"
    end
  end

  def install
    bin.install "execlock"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/execlock --version")
  end
end
