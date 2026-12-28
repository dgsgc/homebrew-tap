cask "astro-session-downloader" do
  arch arm: "Apple-Silicon", intel: "Intel"

  version "1.3.1"
  sha256 arm:   "f868d7c19f414791ec5d38d1a07556a958482f59cc888c888f098967e70bd8c5",
         intel: "865d49fb4dc9c36cd014eb2ea12fd56a7cd04e56d2fd88f1a1ada7bbef59c6b3"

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
