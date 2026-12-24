class Wikimesh < Formula
  desc "Query local Markdown knowledge graphs"
  homepage "https://github.com/arthurwangwsx-code/homebrew-wikimesh"
  version "0.3.0"

  on_macos do
    on_arm do
      url "https://github.com/arthurwangwsx-code/homebrew-wikimesh/releases/download/v0.3.0/wikimesh-0.3.0-macos-arm64.tar.gz"
      sha256 "4c1c0794f53afca8153265ad317ad01cfb84afca4667ef74823a77c5eaad0983"
    end
    on_intel do
      url "https://github.com/arthurwangwsx-code/homebrew-wikimesh/releases/download/v0.3.0/wikimesh-0.3.0-macos-x86_64.tar.gz"
      sha256 "cf0fa47a7c6f63cfd2e4a6d7a33f78151faf8b50f5bdd0215b2545396f8b9371"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/arthurwangwsx-code/homebrew-wikimesh/releases/download/v0.3.0/wikimesh-0.3.0-linux-arm64.tar.gz"
      sha256 "b46cef374b3a4bbe4c2d289fffdb1457310e33b293abd31bc31abc61fe1143f3"
    end
    on_intel do
      url "https://github.com/arthurwangwsx-code/homebrew-wikimesh/releases/download/v0.3.0/wikimesh-0.3.0-linux-x86_64.tar.gz"
      sha256 "9115551d94502b59cd135ce9b12bd2ef4b0f94804d60937ea9b548b52b8f42e4"
    end
  end

  def install
    bin.install "wk"
  end

  test do
    assert_equal "wk #{version}", shell_output("#{bin}/wk --version").strip
  end
end
