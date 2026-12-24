class Wikimesh < Formula
  desc "Query local Markdown knowledge graphs"
  homepage "https://github.com/arthurwangwsx-code/homebrew-wikimesh"
  version "0.3.3"

  on_macos do
    on_arm do
      url "https://github.com/arthurwangwsx-code/homebrew-wikimesh/releases/download/v0.3.3/wikimesh-0.3.3-macos-arm64.tar.gz"
      sha256 "f0c1b9d5059c9b5d5190d819b85903acb0fb142faf7d79fc380adc0957fae4ba"
    end
    on_intel do
      url "https://github.com/arthurwangwsx-code/homebrew-wikimesh/releases/download/v0.3.3/wikimesh-0.3.3-macos-x86_64.tar.gz"
      sha256 "16d1d7d5c780b46f72f4645adc4e668ffd438061fd479570bc1eeacb58eedcc2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/arthurwangwsx-code/homebrew-wikimesh/releases/download/v0.3.3/wikimesh-0.3.3-linux-arm64.tar.gz"
      sha256 "010884464a6ffc9246575fb1a2ede7c2e45bafc3146a4705b3d70ffa0f862988"
    end
    on_intel do
      url "https://github.com/arthurwangwsx-code/homebrew-wikimesh/releases/download/v0.3.3/wikimesh-0.3.3-linux-x86_64.tar.gz"
      sha256 "fb0d25fc6434c6d1a2a5a54afd135f95b3471b20631a32173158e4520010d530"
    end
  end

  def install
    bin.install "wk"
  end

  test do
    assert_equal "wk #{version}", shell_output("#{bin}/wk --version").strip
  end
end
