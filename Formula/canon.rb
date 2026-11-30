class Canon < Formula
  desc "Deterministic, content-addressed typesetting for technical briefs"
  homepage "https://oncanon.dev/"
  url "https://github.com/oncanon/canon/releases/download/v0.1.3/canon-0.1.3.tgz"
  sha256 "09ff8094210cbb2253d95af13452a108f7f3f964a09bf6bde2fe266ab7b68351"
  license "Apache-2.0"

  depends_on "node"

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink libexec.glob("bin/*")
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/canon --version").strip
  end
end
