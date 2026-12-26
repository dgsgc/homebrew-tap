cask "astro-session-downloader" do
  arch arm: "Apple-Silicon", intel: "Intel"

  version "1.2.1"
  sha256 arm:   "822d00c1d3ac892e8b453f7cf1ebc8e1f13904cfac4c07f460b44f173c35b376",
         intel: "d39268ffba0ef108113d389ffe12daaba6429ed419617db9b4a3a5dc52879920"

  url "https://github.com/dgsgc/astro-session-downloader/releases/download/v#{version}/Astro-Session-Downloader-#{arch}.zip"
  name "Astro Session Downloader"
  desc "Copies each night's astro imaging frames to your drive and checks every copy"
  homepage "https://astroimagingtools.com/astro-session-downloader/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :ventura

  app "Astro Session Downloader.app"

  uninstall launchctl: "io.github.dgsgc.astro-session-downloader",
            quit:      "io.github.dgsgc.astro-session-downloader.app"

  zap trash: "~/Library/Application Support/Astro Session Downloader"
end
