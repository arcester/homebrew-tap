cask "paella" do
  version "1.0.1"
  sha256 "19da614da32d878794172fe4824bbf3a19f1018f1b38aba629ec88a3247cb589"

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
