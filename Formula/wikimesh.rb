class Wikimesh < Formula
  desc "Query local Markdown knowledge graphs"
  homepage "https://github.com/arthurwangwsx-code/homebrew-wikimesh"
  version "0.3.1"

  on_macos do
    on_arm do
      url "https://github.com/arthurwangwsx-code/homebrew-wikimesh/releases/download/v0.3.1/wikimesh-0.3.1-macos-arm64.tar.gz"
      sha256 "bab7976b3bb1bef1b5569392a926d3445437cfe999762bd66ba8390c06897680"
    end
    on_intel do
      url "https://github.com/arthurwangwsx-code/homebrew-wikimesh/releases/download/v0.3.1/wikimesh-0.3.1-macos-x86_64.tar.gz"
      sha256 "4cbb5a7ad7ddbc13f1dbb8eb842d140b57c882d908679bce6601d1bc9ff82a19"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/arthurwangwsx-code/homebrew-wikimesh/releases/download/v0.3.1/wikimesh-0.3.1-linux-arm64.tar.gz"
      sha256 "ff31c5d77aa08e2e2af6652db02db63a27934e482ce47d392cbdadf7546fdd57"
    end
    on_intel do
      url "https://github.com/arthurwangwsx-code/homebrew-wikimesh/releases/download/v0.3.1/wikimesh-0.3.1-linux-x86_64.tar.gz"
      sha256 "78ca8ce4ccd4d0e19444fb151c1f6ed1e2d31bbc7509c63fcc1f28d4c839b63d"
    end
  end

  def install
    bin.install "wk"
  end

  test do
    assert_equal "wk #{version}", shell_output("#{bin}/wk --version").strip
  end
end
