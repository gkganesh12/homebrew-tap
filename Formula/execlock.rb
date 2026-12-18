# Rendered by scripts/render-formula.sh from a release's SHA256SUMS.
# Do not edit the generated execlock.rb by hand.
class Execlock < Formula
  desc "Pin and guard the files AI coding agents and IDEs execute automatically"
  homepage "https://github.com/gkganesh12/execlock"
  license "Apache-2.0"

  on_macos do
    on_intel do
      url "https://github.com/gkganesh12/execlock/releases/download/v0.4.0/execlock-x86_64-apple-darwin.tar.gz"
      sha256 "5207b82a356603b2466908952d226a133ae84929ee30c06ea87cef7bc98d13fa"
    end
    on_arm do
      url "https://github.com/gkganesh12/execlock/releases/download/v0.4.0/execlock-aarch64-apple-darwin.tar.gz"
      sha256 "095e7fcb4bb5de9b8707ffa6653658609dbf934ad5d8fb37c70c2c16efb8ad9c"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/gkganesh12/execlock/releases/download/v0.4.0/execlock-x86_64-unknown-linux-musl.tar.gz"
      sha256 "1807c2ec8e768dbf8daa5da00c4d09a35fd6d3a72896a2c8d05f698081683368"
    end
    on_arm do
      url "https://github.com/gkganesh12/execlock/releases/download/v0.4.0/execlock-aarch64-unknown-linux-musl.tar.gz"
      sha256 "b0cf87e46f0afa09af64a3ad195181ff28eb0a746a224f12747224d1dc726bda"
    end
  end

  def install
    bin.install "execlock"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/execlock --version")
  end
end
