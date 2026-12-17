# Rendered by scripts/render-formula.sh from a release's SHA256SUMS.
# Do not edit the generated execlock.rb by hand.
class Execlock < Formula
  desc "Pin and guard the files AI coding agents and IDEs execute automatically"
  homepage "https://github.com/gkganesh12/execlock"
  license "Apache-2.0"

  on_macos do
    on_intel do
      url "https://github.com/gkganesh12/execlock/releases/download/v0.2.0/execlock-x86_64-apple-darwin.tar.gz"
      sha256 "1378940b43b0803bff290447d8b2604940f692491cf097efc9181eae876e9850"
    end
    on_arm do
      url "https://github.com/gkganesh12/execlock/releases/download/v0.2.0/execlock-aarch64-apple-darwin.tar.gz"
      sha256 "cc507b3aeb3240bda8d8f957aaed947baff8a60808ba61e2b129d1bfabae88ae"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/gkganesh12/execlock/releases/download/v0.2.0/execlock-x86_64-unknown-linux-musl.tar.gz"
      sha256 "14fe43a17147a2a71f8b2b10b8345b04f102f7dec32fa02397060b29134b0a43"
    end
    on_arm do
      url "https://github.com/gkganesh12/execlock/releases/download/v0.2.0/execlock-aarch64-unknown-linux-musl.tar.gz"
      sha256 "f32634f21498602565b756b533cfa55df513f4dd0be7ec388ef05573c5bc2342"
    end
  end

  def install
    bin.install "execlock"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/execlock --version")
  end
end
