cask "rorotify" do
  version "0.2.3"
  sha256 "5465ebbcdc987b2171cb5265ed3e6c55083d21a5a2bed7ba1ce4c95e358b9fb9"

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
