class Wikimesh < Formula
  desc "Query local Markdown knowledge graphs"
  homepage "https://github.com/arthurwangwsx-code/homebrew-wikimesh"
  version "0.2.0"

  on_macos do
    on_arm do
      url "https://github.com/arthurwangwsx-code/homebrew-wikimesh/releases/download/v0.2.0/wikimesh-0.2.0-macos-arm64.tar.gz"
      sha256 "b6d6896f8cd65c17d5911c35a3404c3a762a46716ebc46ae838cfe1bd625df7f"
    end
    on_intel do
      url "https://github.com/arthurwangwsx-code/homebrew-wikimesh/releases/download/v0.2.0/wikimesh-0.2.0-macos-x86_64.tar.gz"
      sha256 "3b083022379c47ab2d4aa4ffb3f4243cf5f30c012bc155e37a29de86fad5a19b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/arthurwangwsx-code/homebrew-wikimesh/releases/download/v0.2.0/wikimesh-0.2.0-linux-arm64.tar.gz"
      sha256 "4569161b325f36f5f9a3ad0bee95593c3ea33134bbdd8dddd98b258f5e2b3b73"
    end
    on_intel do
      url "https://github.com/arthurwangwsx-code/homebrew-wikimesh/releases/download/v0.2.0/wikimesh-0.2.0-linux-x86_64.tar.gz"
      sha256 "1d29b94d4845802277ccf251efe96deb425fb0614e1e70af9b206013dee6c9bd"
    end
  end

  def install
    bin.install "wk"
  end

  test do
    assert_equal "wk #{version}", shell_output("#{bin}/wk --version").strip
  end
end
