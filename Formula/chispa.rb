class Chispa < Formula
  desc "Hot debug loop for Flutter: skips native rebuilds and checks only what changed"
  homepage "https://github.com/JashDev/chispa"
  version "0.3.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    url "https://github.com/JashDev/chispa/releases/download/v0.3.0/chispa-v0.3.0-macos-universal.tar.gz"
    sha256 "6035d6eeb6c7db663bdfbe69e559c63edbb747a48b275df90e116dfa516b4bc6"
  end

  on_linux do
    on_intel do
      url "https://github.com/JashDev/chispa/releases/download/v0.3.0/chispa-v0.3.0-linux-x86_64.tar.gz"
      sha256 "e6f4b1fa86138a479e574e29b8ac56ba59e8ae7160ab6777846ca2b971b6a367"
    end
    on_arm do
      url "https://github.com/JashDev/chispa/releases/download/v0.3.0/chispa-v0.3.0-linux-arm64.tar.gz"
      sha256 "f21640a691dde58aeeb2a755a5db6d48bb4a64c4d9513c48e198008b2089d03f"
    end
  end

  def install
    bin.install "chispa"
  end

  test do
    assert_match "chispa #{version}", shell_output("#{bin}/chispa --version")
  end
end
