class Wikimesh < Formula
  desc "Query local Markdown knowledge graphs"
  homepage "https://github.com/arthurwangwsx-code/homebrew-wikimesh"
  version "0.5.0"

  on_macos do
    on_arm do
      url "https://github.com/arthurwangwsx-code/homebrew-wikimesh/releases/download/v0.5.0/wikimesh-0.5.0-macos-arm64.tar.gz"
      sha256 "9df879b377e6bc21e8abf9c69e154e348a3ac22620cf1586ef79d5dfac5e4816"
    end
    on_intel do
      url "https://github.com/arthurwangwsx-code/homebrew-wikimesh/releases/download/v0.5.0/wikimesh-0.5.0-macos-x86_64.tar.gz"
      sha256 "ee5c7eeb633dc8211080ef77b2db79404487a9d1bd3d75b9749bb2768debde00"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/arthurwangwsx-code/homebrew-wikimesh/releases/download/v0.5.0/wikimesh-0.5.0-linux-arm64.tar.gz"
      sha256 "4b944c26ecf0c66ac2997021d75f9b16608d645c7dafe714df0ad23b38eee7b8"
    end
    on_intel do
      url "https://github.com/arthurwangwsx-code/homebrew-wikimesh/releases/download/v0.5.0/wikimesh-0.5.0-linux-x86_64.tar.gz"
      sha256 "ba52ed56b4cc16a732ee2f0263616abe068582fef5932fefa64d8db9891226d2"
    end
  end

  def install
    bin.install "wk"
  end

  test do
    assert_equal "wk #{version}", shell_output("#{bin}/wk --version").strip
  end
end
