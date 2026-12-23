cask "kite" do
  version "0.1.12"
  sha256 "368c3b6d4e9bb6106c607683414b79ee90a55b367beb2c29a203ee34711ae612"

  url "https://dl.khaisa.studio/kite/Kite-#{version}.dmg"
  name "Kite"
  desc "AI browser that drives the agents you already have, and an MCP browser for them"
  homepage "https://kite.khaisa.studio"

  livecheck do
    url "https://dl.khaisa.studio/kite/latest.json"
    strategy :json do |json|
      json["version"]
    end
  end

  depends_on arch: :arm64
  depends_on macos: ">= :sequoia"

  app "Kite.app"

  # The app isn't notarized yet; without this macOS refuses to open it.
  postflight do
    system_command "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "#{appdir}/Kite.app"]
  end

  zap trash: [
    "~/Library/Application Support/Kite",
    "~/Library/Logs/Kite",
  ]
end
