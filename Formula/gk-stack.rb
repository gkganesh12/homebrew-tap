class GkStack < Formula
  desc "Grounded Knowledge Stack: an operating system for AI-assisted development"
  homepage "https://github.com/gkganesh12/gk-stack"
  url "https://registry.npmjs.org/gk-stack/-/gk-stack-1.2.0.tgz"
  sha256 "15060fd6efa525da3669b03c57bbda2233522e760bd4fc6c389ca72dac98f52e"
  license "MIT"

  depends_on "node"

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink Dir["#{libexec}/bin/*"]
  end

  test do
    assert_match "Grounded Knowledge Stack", shell_output("#{bin}/gk-stack help")
    assert_match "gk-graph", shell_output("#{bin}/gk-stack list")
  end
end
