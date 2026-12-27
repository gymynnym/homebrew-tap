class Avash < Formula
  desc "Update avatars automatically across providers based on configured events"
  homepage "https://github.com/gymynnym/avash"
  license "Apache-2.0"

  livecheck do
    url :homepage
    regex(/\Av(\d+\.\d+\.\d+)\z/i)
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/gymynnym/avash/releases/download/v0.2.1/avash_v0.2.1_darwin_arm64.tar.gz"
      sha256 "d983f7a37abc0a1fe873ced420bdf974e045c0bd3c97a7bb78394dfea2126696"
    end

    on_intel do
      url "https://github.com/gymynnym/avash/releases/download/v0.2.1/avash_v0.2.1_darwin_amd64.tar.gz"
      sha256 "012cec4cd44b29767e0782be147c4fa890edf68357633b0fb90a529af8f0bb5f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/gymynnym/avash/releases/download/v0.2.1/avash_v0.2.1_linux_arm64.tar.gz"
      sha256 "6cd7977eb4ce67bd08d9456e10f68ce1cf59f2b5e48077d062a474885aae580c"
    end

    on_intel do
      url "https://github.com/gymynnym/avash/releases/download/v0.2.1/avash_v0.2.1_linux_amd64.tar.gz"
      sha256 "9c4680211566fce764c1d9379ccdcd036f95c43441ed4dffa26c00f6aa6f4d76"
    end
  end

  def install
    bin.install "avash"
  end

  test do
    assert_match "avash v#{version}", shell_output("#{bin}/avash version")
  end
end
