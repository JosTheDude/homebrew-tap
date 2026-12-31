cask "navring@beta" do
  version "0.2.2"
  sha256 "9af6f7ba9914130d9826c806a999249201d4070d10a7349bed08ba2e672b1cd1"

  url "https://github.com/JosTheDude/navring/releases/download/v#{version}/Navring-#{version}.zip"
  name "Navring"
  desc "Radial menu of file, media and system tools"
  homepage "https://github.com/JosTheDude/navring"

  livecheck do
    skip "Updated by the release workflow"
  end

  auto_updates true
  conflicts_with cask: "navring"
  depends_on macos: :sonoma

  app "Navring.app"

  # Release builds are not notarized, so Gatekeeper would block the first launch.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/Navring.app"]
  end

  uninstall quit: "io.github.josthedude.Navring"

  # The folder in the trash list holds the note that sleep must be turned back on, so that happens first. The rule
  # installed for lid-closed mode allows exactly this command without a password.
  zap script: {
        executable: "/bin/sh",
        args:       ["-c", "! test -e /etc/sudoers.d/navring-$(id -u) || sudo -n /usr/bin/pmset -a disablesleep 0"],
      },
      delete: "/etc/sudoers.d/navring-*",
      trash:  [
        "~/Library/Application Support/Navring",
        "~/Library/Preferences/io.github.josthedude.Navring.plist",
      ]
end
