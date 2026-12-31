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
      url "https://github.com/gymynnym/avash/releases/download/v0.2.2/avash_v0.2.2_darwin_arm64.tar.gz"
      sha256 "bd9987556a1eb435e5f5f717ea5f65ad98fd2bb77c48d0260005e0a976eef252"
    end

    on_intel do
      url "https://github.com/gymynnym/avash/releases/download/v0.2.2/avash_v0.2.2_darwin_amd64.tar.gz"
      sha256 "030ea8665e21806fdec230eeafbf0864860963a82c6f08d776b9c44700ba4a9e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/gymynnym/avash/releases/download/v0.2.2/avash_v0.2.2_linux_arm64.tar.gz"
      sha256 "db14c257d51a91c2e3df4bc9c2a0442f5e552a683ff2e1ce6ba7ba56a5757ef0"
    end

    on_intel do
      url "https://github.com/gymynnym/avash/releases/download/v0.2.2/avash_v0.2.2_linux_amd64.tar.gz"
      sha256 "ad899958b9d68101e309e6ce7cba6748b6c1b0fb2d6ad7f8a6d48ed6522cd97e"
    end
  end

  def install
    bin.install "avash"
  end

  test do
    assert_match "avash v#{version}", shell_output("#{bin}/avash version")
  end
end
