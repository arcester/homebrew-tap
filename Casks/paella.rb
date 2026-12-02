cask "paella" do
  version "1.0.2"
  sha256 "1916c24cd7d66c45df6f33a27e37727cb11c03bd4933dfc2e3ceb12f20e781e6"

  url "https://github.com/arcester/paella/releases/download/v#{version}/Paella-#{version}.zip"
  name "Paella"
  desc "Menu bar thermostat for fanless MacBook Air"
  homepage "https://github.com/arcester/paella"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Paella.app"

  # Not `launchctl:` here: brew upgrade runs uninstall and would delete the watchdog agent.
  uninstall quit: "com.guzman.Paella"

  zap launchctl: "com.guzman.Paella.watchdog",
      delete:    "/etc/sudoers.d/paella",
      trash:     [
        "~/Library/Application Support/Paella",
        "~/Library/LaunchAgents/com.guzman.Paella.watchdog.plist",
        "~/Library/Preferences/com.guzman.Paella.plist",
      ]
end
