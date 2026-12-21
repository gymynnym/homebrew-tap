cask "rorotify" do
  version "0.2.1"
  sha256 "e65da427b453354b367386c0ab19a5cf0558034564a49e1e5a5351038c208e4b"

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
