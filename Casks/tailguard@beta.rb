cask "tailguard@beta" do
  version "0.4.0-beta.1"
  sha256 "1b9021b66a2d779b83b2073176623ebe984685d41c4859ac36b9e29d272e28c6"

  url "https://github.com/JosTheDude/tailguard/releases/download/v#{version}/Tailguard-#{version}.zip"
  name "Tailguard"
  desc "Run Tailscale alongside your other VPNs from the menu bar"
  homepage "https://github.com/JosTheDude/tailguard"

  livecheck do
    skip "Updated by the release workflow"
  end

  conflicts_with cask: "tailguard"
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
    or use: brew uninstall --zap tailguard@beta
  EOS
end
