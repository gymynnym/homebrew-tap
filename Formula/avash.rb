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
      url "https://github.com/gymynnym/avash/releases/download/v0.2.0/avash_v0.2.0_darwin_arm64.tar.gz"
      sha256 "130133f1a23e6eb91d24789833481624ace4992fc13ae7aa99c5bf8cd87262e8"
    end

    on_intel do
      url "https://github.com/gymynnym/avash/releases/download/v0.2.0/avash_v0.2.0_darwin_amd64.tar.gz"
      sha256 "b07cb6605d4b165572a8612df095574ae3969aec1dc3dd096cceb1bcf1ffd303"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/gymynnym/avash/releases/download/v0.2.0/avash_v0.2.0_linux_arm64.tar.gz"
      sha256 "3987d725745f60bdf8652ad4799c1012d49ee64296e286ebcea3ed5c1ab7a30d"
    end

    on_intel do
      url "https://github.com/gymynnym/avash/releases/download/v0.2.0/avash_v0.2.0_linux_amd64.tar.gz"
      sha256 "8cdbe44accbaf26afb2ad737ad02a5ef77271148d1340edf93fcd65574164c66"
    end
  end

  def install
    bin.install "avash"
  end

  test do
    assert_match "avash v#{version}", shell_output("#{bin}/avash version")
  end
end
