class Shopsavvy < Formula
  desc "Price comparison from your terminal - search products, compare prices, track deals"
  homepage "https://shopsavvy.com/integrations/cli"
  version "1.0.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/shopsavvy/shopsavvy-cli/releases/download/v1.0.0/shopsavvy-1.0.0-darwin-arm64.tar.gz"
      sha256 "513d3a7d3ad327360f25f2571dcebff6b367c0763938ff4adbb54abe86aa489d"
    end
    on_intel do
      url "https://github.com/shopsavvy/shopsavvy-cli/releases/download/v1.0.0/shopsavvy-1.0.0-darwin-x64.tar.gz"
      sha256 "b993b1a934131675a49d7772c83a839f21671332491f078fbf1f8658e805deda"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/shopsavvy/shopsavvy-cli/releases/download/v1.0.0/shopsavvy-1.0.0-linux-arm64.tar.gz"
      sha256 "56758bfd6d86ad336753b7135205f69d5ac75c6ca0a791231e8325ac68087ef1"
    end
    on_intel do
      url "https://github.com/shopsavvy/shopsavvy-cli/releases/download/v1.0.0/shopsavvy-1.0.0-linux-x64.tar.gz"
      sha256 "42e50f5775ab9829196af27603603cf8449b8ff422f1580dd40e65dea6ba4115"
    end
  end

  def install
    bin.install "shopsavvy"
  end

  test do
    assert_match "shopsavvy #{version}", shell_output("#{bin}/shopsavvy version")
  end
end
