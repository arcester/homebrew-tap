cask "paella" do
  version "1.0.4"
  sha256 "0c74ceb4c7b30a6243761e86492913b7013af8dead8578e16248bbd38c2163f6"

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
