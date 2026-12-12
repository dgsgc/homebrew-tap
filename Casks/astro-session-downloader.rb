cask "astro-session-downloader" do
  arch arm: "Apple-Silicon", intel: "Intel"

  version "1.0.5"
  sha256 arm:   "e4602e749e792203101433de9ed240239a069dfbc48b8bfaa97508a2f5ad1baa",
         intel: "6e4d1f9aa996fa903d804bc23dca7aa02be7e7f9bf02283a0b99f3a5f8406a6d"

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
