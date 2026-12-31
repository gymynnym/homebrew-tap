cask "rorotify" do
  version "0.2.4"
  sha256 "d814b6a96eeb21be0d1af5157e04cf1384d58a9b3bd2c4c5fc574319f9d09312"

  url "https://github.com/gymynnym/rorotify/releases/download/client-v#{version}/rorotify-client-v#{version}-macos-arm64.zip"
  name "Rorotify"
  desc "Native Spotify desktop client built with Rust and GPUI"
  homepage "https://github.com/gymynnym/rorotify"

  livecheck do
    url :url
    regex(/\Aclient-v(\d+\.\d+\.\d+)\z/)
    strategy :github_releases
  end

  depends_on arch: :arm64
  depends_on :macos

  app "rorotify.app"
  binary "#{appdir}/rorotify.app/Contents/MacOS/rorotify"
end
