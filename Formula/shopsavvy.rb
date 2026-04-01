class Shopsavvy < Formula
  desc "Price comparison from your terminal - search products, compare prices, track deals"
  homepage "https://github.com/shopsavvy/shopsavvy-cli"
  url "https://github.com/shopsavvy/shopsavvy-cli/archive/refs/heads/main.tar.gz"
  version "1.0.0"
  license "MIT"

  depends_on "oven-sh/bun/bun"

  def install
    system "bun", "install"
    system "bun", "build", "--compile", "src/cli.ts", "--outfile", "shopsavvy"
    bin.install "shopsavvy"
  end

  test do
    assert_match "shopsavvy", shell_output("#{bin}/shopsavvy version")
  end
end
