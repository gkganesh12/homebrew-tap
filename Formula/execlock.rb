# Rendered by scripts/render-formula.sh from a release's SHA256SUMS.
# Do not edit the generated execlock.rb by hand.
class Execlock < Formula
  desc "Pin and guard the files AI coding agents and IDEs execute automatically"
  homepage "https://github.com/gkganesh12/execlock"
  version "0.1.0"
  license "Apache-2.0"

  on_macos do
    on_intel do
      url "https://github.com/gkganesh12/execlock/releases/download/v0.1.0/execlock-x86_64-apple-darwin.tar.gz"
      sha256 "fb6833f99426e57d56a4e7ffe70717e9e07f8c4d2f93db333eab0ea75f0157c2"
    end
    on_arm do
      url "https://github.com/gkganesh12/execlock/releases/download/v0.1.0/execlock-aarch64-apple-darwin.tar.gz"
      sha256 "aeee18c1188a99540e23adf77884c448e2e249b43993d97546b5e107dd7bffec"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/gkganesh12/execlock/releases/download/v0.1.0/execlock-x86_64-unknown-linux-musl.tar.gz"
      sha256 "367c0c0b63b72927a4018fc37d1a44e8aeb16d7e61ad0ed4f25a9bd7f8b72cd2"
    end
    on_arm do
      url "https://github.com/gkganesh12/execlock/releases/download/v0.1.0/execlock-aarch64-unknown-linux-musl.tar.gz"
      sha256 "8df6b0a11e323abf52514c54d84367525ca02bd8bf067543a80fde2d4b7963d4"
    end
  end

  def install
    bin.install "execlock"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/execlock --version")
  end
end
