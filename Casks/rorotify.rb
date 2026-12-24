cask "rorotify" do
  version "0.2.2"
  sha256 "607c1acc60a47412c30977ecf15e2177b5bbc1d9d0cb5c3adc9ceb15e253f561"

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
