class Canon < Formula
  desc "Deterministic, content-addressed typesetting for technical briefs"
  homepage "https://oncanon.dev/"
  url "https://github.com/oncanon/canon/releases/download/v0.2.0/canon-0.2.0.tgz"
  sha256 "d3276420359b30c7909d3ba650cebec708d27096a4ba2be8a74c7ae8b1444f25"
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
