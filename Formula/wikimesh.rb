class Wikimesh < Formula
  desc "Query local Markdown knowledge graphs"
  homepage "https://github.com/arthurwangwsx-code/homebrew-wikimesh"
  version "0.5.1"

  on_macos do
    on_arm do
      url "https://github.com/arthurwangwsx-code/homebrew-wikimesh/releases/download/v0.5.1/wikimesh-0.5.1-macos-arm64.tar.gz"
      sha256 "0539ce19852de70f4a751e9f3647bd200befa32fe6282123df6c9a17be0d5f12"
    end
    on_intel do
      url "https://github.com/arthurwangwsx-code/homebrew-wikimesh/releases/download/v0.5.1/wikimesh-0.5.1-macos-x86_64.tar.gz"
      sha256 "e26c00b170936743d83a50646528c96d7d5612255a9bb571d233090ab832a6f1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/arthurwangwsx-code/homebrew-wikimesh/releases/download/v0.5.1/wikimesh-0.5.1-linux-arm64.tar.gz"
      sha256 "0dc92bbe42d647e5b61a42d5edbf89e3989758ded86ac01cc8cdec9fb63adb6b"
    end
    on_intel do
      url "https://github.com/arthurwangwsx-code/homebrew-wikimesh/releases/download/v0.5.1/wikimesh-0.5.1-linux-x86_64.tar.gz"
      sha256 "52ae47ee3b355127f5d2616f266a6bd36d2403b9040f616d93c44020de13ae48"
    end
  end

  def install
    bin.install "wk"
  end

  test do
    assert_equal "wk #{version}", shell_output("#{bin}/wk --version").strip
  end
end
