class Wikimesh < Formula
  desc "Query local Markdown knowledge graphs"
  homepage "https://github.com/arthurwangwsx-code/homebrew-wikimesh"
  version "0.4.0"

  on_macos do
    on_arm do
      url "https://github.com/arthurwangwsx-code/homebrew-wikimesh/releases/download/v0.4.0/wikimesh-0.4.0-macos-arm64.tar.gz"
      sha256 "df4588af0519453423b6ad6e79d8bbf5d8ce7b3ed6404b4ef57f7524397533c5"
    end
    on_intel do
      url "https://github.com/arthurwangwsx-code/homebrew-wikimesh/releases/download/v0.4.0/wikimesh-0.4.0-macos-x86_64.tar.gz"
      sha256 "a2c46414b8580052aa164d0d62acf09714894df2853232ed5f9e271e9c2fb699"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/arthurwangwsx-code/homebrew-wikimesh/releases/download/v0.4.0/wikimesh-0.4.0-linux-arm64.tar.gz"
      sha256 "ef42c3b203a1e839f63235f258210b018d30cd94ec8645fad4e7e926c4f9366d"
    end
    on_intel do
      url "https://github.com/arthurwangwsx-code/homebrew-wikimesh/releases/download/v0.4.0/wikimesh-0.4.0-linux-x86_64.tar.gz"
      sha256 "9af2d1df651666bf5f783f64d3c8416cd58f442c8b9e4ed09c17df605529a13d"
    end
  end

  def install
    bin.install "wk"
  end

  test do
    assert_equal "wk #{version}", shell_output("#{bin}/wk --version").strip
  end
end
