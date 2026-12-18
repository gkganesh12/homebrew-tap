# Rendered by scripts/render-formula.sh from a release's SHA256SUMS.
# Do not edit the generated execlock.rb by hand.
class Execlock < Formula
  desc "Pin and guard the files AI coding agents and IDEs execute automatically"
  homepage "https://github.com/gkganesh12/execlock"
  license "Apache-2.0"

  on_macos do
    on_intel do
      url "https://github.com/gkganesh12/execlock/releases/download/v0.3.0/execlock-x86_64-apple-darwin.tar.gz"
      sha256 "0070ec62828ba07b032c89944133df01bf184bd62bbce51a38f2867860cf3164"
    end
    on_arm do
      url "https://github.com/gkganesh12/execlock/releases/download/v0.3.0/execlock-aarch64-apple-darwin.tar.gz"
      sha256 "1a479c06b9288951e96bf90cb387ba93831f84bfd68c28f0bba50cfbfc5a05e7"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/gkganesh12/execlock/releases/download/v0.3.0/execlock-x86_64-unknown-linux-musl.tar.gz"
      sha256 "64c42581e584ba26ea17c9e718b3b6e6ed9c9c86e237263ab8cdf06a213efb4f"
    end
    on_arm do
      url "https://github.com/gkganesh12/execlock/releases/download/v0.3.0/execlock-aarch64-unknown-linux-musl.tar.gz"
      sha256 "55f48246f1bb93ac51c8c34e0fd8f8226369c6c37bc33744bad211154b746efc"
    end
  end

  def install
    bin.install "execlock"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/execlock --version")
  end
end
