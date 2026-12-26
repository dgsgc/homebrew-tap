cask "astro-session-downloader" do
  arch arm: "Apple-Silicon", intel: "Intel"

  version "1.2.0"
  sha256 arm:   "a787a80393f6d9476f9be674cca68311c2f9cfd1a303b674615fc0e27070dffa",
         intel: "994aeacaaae4c341317a75caa13470af350718edf8de07bad76dbe9027281e72"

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
