cask "paella" do
  version "1.0.3"
  sha256 "58ba6629be881ae13ccbb7b439d96cafa2cbcf9c44352f2667f196c937d914ae"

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
