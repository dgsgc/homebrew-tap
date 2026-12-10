cask "astro-session-downloader" do
  arch arm: "Apple-Silicon", intel: "Intel"

  version "1.0.4"
  sha256 arm:   "59ed4649b843285e4a7288f6d3f3e293dacc9f8236a6588cb81d18b76f8b4f49",
         intel: "3d97700d29dd2a0891223b28781bbec19217e137ba07c878d5a12eb594e26626"

  url "https://github.com/dgsgc/astro-session-downloader/releases/download/v#{version}/Astro-Session-Downloader-#{arch}.zip"
  name "Astro Session Downloader"
  desc "Copies each night's astro imaging frames to your drive and checks every copy"
  homepage "https://astroimagingtools.com/astro-session-downloader/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :ventura"

  app "Astro Session Downloader.app"

  uninstall launchctl: "io.github.dgsgc.astro-session-downloader",
            quit:      "io.github.dgsgc.astro-session-downloader.app"

  zap trash: "~/Library/Application Support/Astro Session Downloader"
end
