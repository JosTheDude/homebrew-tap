cask "tailguard" do
  version "0.4.0"
  sha256 "8da5c28839a2b5fa8dd65ca3a47c970d8376589b6fb87e3438413a15a4e53f9e"

  url "https://github.com/JosTheDude/tailguard/releases/download/v#{version}/Tailguard-#{version}.zip"
  name "Tailguard"
  desc "Run Tailscale alongside your other VPNs from the menu bar"
  homepage "https://github.com/JosTheDude/tailguard"

  livecheck do
    url :url
    strategy :github_latest
  end

  conflicts_with cask: "tailguard@beta"
  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Tailguard.app"

  # Release builds are not notarized, so Gatekeeper would block the first launch.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/Tailguard.app"]
  end

  uninstall quit: "io.github.josthedude.Tailguard"

  # Not in uninstall: upgrades run that too, and it would delete saved profiles.
  zap script: {
        executable:   "/Library/Application Support/Tailguard/tailguardd",
        args:         ["uninstall"],
        sudo:         true,
        must_succeed: false,
      },
      trash:  "~/Library/Preferences/io.github.josthedude.Tailguard.plist"

  caveats <<~EOS
    Before uninstalling, choose Settings > Helper > Uninstall in the app,
    or use: brew uninstall --zap tailguard
  EOS
end
