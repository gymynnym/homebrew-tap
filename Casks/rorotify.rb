cask "rorotify" do
  version "0.2.0"
  sha256 "8c704eda2f5771c65116421441bee89c23c52bfaa710d65c05395732b0f9b44c"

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
