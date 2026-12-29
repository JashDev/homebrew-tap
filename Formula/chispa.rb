class Chispa < Formula
  desc "Hot debug loop for Flutter: skips native rebuilds and checks only what changed"
  homepage "https://github.com/JashDev/chispa"
  version "0.2.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    url "https://github.com/JashDev/chispa/releases/download/v0.2.0/chispa-v0.2.0-macos-universal.tar.gz"
    sha256 "a35d66bf8228b06195c884877f7f18065922ab64b527f2928b70314a83541799"
  end

  on_linux do
    on_intel do
      url "https://github.com/JashDev/chispa/releases/download/v0.2.0/chispa-v0.2.0-linux-x86_64.tar.gz"
      sha256 "c2bf819655de3aac12b5943d0460c3b5c704601f5d771e40fb1ec62a03dfa52b"
    end
    on_arm do
      url "https://github.com/JashDev/chispa/releases/download/v0.2.0/chispa-v0.2.0-linux-arm64.tar.gz"
      sha256 "b838c8488756c43949bc9e2a4302c18399a89695018e021be2a7d87ede90be4d"
    end
  end

  def install
    bin.install "chispa"
  end

  test do
    assert_match "chispa #{version}", shell_output("#{bin}/chispa --version")
  end
end
