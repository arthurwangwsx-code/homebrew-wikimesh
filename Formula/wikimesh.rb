class Wikimesh < Formula
  desc "Query local Markdown knowledge graphs"
  homepage "https://github.com/arthurwangwsx-code/homebrew-wikimesh"
  version "0.3.2"

  on_macos do
    on_arm do
      url "https://github.com/arthurwangwsx-code/homebrew-wikimesh/releases/download/v0.3.2/wikimesh-0.3.2-macos-arm64.tar.gz"
      sha256 "82f4bc0c232422fc0548712783c6707f102f9d069c8a599afdcf4c763aae300d"
    end
    on_intel do
      url "https://github.com/arthurwangwsx-code/homebrew-wikimesh/releases/download/v0.3.2/wikimesh-0.3.2-macos-x86_64.tar.gz"
      sha256 "0c20e06608262f96310068a99b08467f60c330722cd928430a2c98c71acb272b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/arthurwangwsx-code/homebrew-wikimesh/releases/download/v0.3.2/wikimesh-0.3.2-linux-arm64.tar.gz"
      sha256 "8d4229730834be1424a422922500793223061827a0941d9c31c2ad38d5db7e66"
    end
    on_intel do
      url "https://github.com/arthurwangwsx-code/homebrew-wikimesh/releases/download/v0.3.2/wikimesh-0.3.2-linux-x86_64.tar.gz"
      sha256 "44a486b0c00b78ee4845b71bbc2c2c3b0c290885123109d7c5f4eefca886b050"
    end
  end

  def install
    bin.install "wk"
  end

  test do
    assert_equal "wk #{version}", shell_output("#{bin}/wk --version").strip
  end
end
