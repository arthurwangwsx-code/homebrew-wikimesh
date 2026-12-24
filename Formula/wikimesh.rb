class Wikimesh < Formula
  desc "Query local Markdown knowledge graphs"
  homepage "https://github.com/arthurwangwsx-code/homebrew-wikimesh"
  version "0.3.4"

  on_macos do
    on_arm do
      url "https://github.com/arthurwangwsx-code/homebrew-wikimesh/releases/download/v0.3.4/wikimesh-0.3.4-macos-arm64.tar.gz"
      sha256 "37cd625975392c62a83563999a072a09c271394f5c9ebc70e714b84836ea4fed"
    end
    on_intel do
      url "https://github.com/arthurwangwsx-code/homebrew-wikimesh/releases/download/v0.3.4/wikimesh-0.3.4-macos-x86_64.tar.gz"
      sha256 "41040c15d4e227a6043f68a4c82ac625f4d5cd7078f9300052b89a5ed50b4d4d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/arthurwangwsx-code/homebrew-wikimesh/releases/download/v0.3.4/wikimesh-0.3.4-linux-arm64.tar.gz"
      sha256 "582d7bb83bdf0be1c7ea3f8f440e7d290fecfb63107b33497a0bb014deadc0e5"
    end
    on_intel do
      url "https://github.com/arthurwangwsx-code/homebrew-wikimesh/releases/download/v0.3.4/wikimesh-0.3.4-linux-x86_64.tar.gz"
      sha256 "19df738d7507427c5a253031dc4e79bf324992cc49d228c7dc91460753a1d15b"
    end
  end

  def install
    bin.install "wk"
  end

  test do
    assert_equal "wk #{version}", shell_output("#{bin}/wk --version").strip
  end
end
