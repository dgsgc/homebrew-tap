# Astro Imaging Tools for Homebrew

Mac apps from [Astro Imaging Tools](https://astroimagingtools.com/), for [Homebrew](https://brew.sh/).

```bash
brew install --cask dgsgc/tap/astro-session-downloader
```

| Cask | What it is |
|---|---|
| `astro-session-downloader` | [Astro Session Downloader](https://astroimagingtools.com/astro-session-downloader/): copies each night's frames off your ASIAIRs and other astro imaging devices to your drive, and checks every copy |

Update with `brew upgrade --cask astro-session-downloader`. `brew uninstall --cask astro-session-downloader` stops its background service and removes the app; add `--zap` to delete its settings too. Your downloaded frames are never touched.

The apps are signed and notarised by Apple. Each cask downloads the same file as the app's GitHub release, checked against its SHA-256.
