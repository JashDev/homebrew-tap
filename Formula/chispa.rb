class Chispa < Formula
  desc "Hot debug loop for Flutter: skips native rebuilds and checks only what changed"
  homepage "https://github.com/JashDev/chispa"
  version "0.3.1"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    url "https://github.com/JashDev/chispa/releases/download/v0.3.1/chispa-v0.3.1-macos-universal.tar.gz"
    sha256 "ed448fbd5ae2794c4320b5d6232a00c402a075fa419eedb62bc433d30e6765c3"
  end

  on_linux do
    on_intel do
      url "https://github.com/JashDev/chispa/releases/download/v0.3.1/chispa-v0.3.1-linux-x86_64.tar.gz"
      sha256 "5c5a1b18c16344fc3ab8d368abb10b2b603c332d1f773b3efd068817c71aa698"
    end
    on_arm do
      url "https://github.com/JashDev/chispa/releases/download/v0.3.1/chispa-v0.3.1-linux-arm64.tar.gz"
      sha256 "f04e821afe18f3cf24e436ac61028d37cf9396e9a030ff601ae8f1a47bc77e78"
    end
  end

  def install
    bin.install "chispa"
  end

  test do
    assert_match "chispa #{version}", shell_output("#{bin}/chispa --version")
  end
end
