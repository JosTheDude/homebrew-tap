cask "twenty" do
  version "1.6.0"
  sha256 "b2f2fcfa285007cd64296c11cd7dbed68bb14d3dd66cb692f18f5ec05a0b93c2"

  url "https://github.com/JosTheDude/twenty/releases/download/v#{version}/Twenty-#{version}.zip"
  name "Twenty"
  desc "Menu bar reminder for the 20-20-20 eye break rule"
  homepage "https://github.com/JosTheDude/twenty"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "Twenty.app"

  # Release builds are not notarized, so Gatekeeper would block the first launch.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/Twenty.app"]
  end

  uninstall quit: "io.github.josthedude.Twenty"

  zap trash: "~/Library/Preferences/io.github.josthedude.Twenty.plist"
end
