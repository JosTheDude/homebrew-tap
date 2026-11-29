cask "twenty" do
  version "1.5.0"
  sha256 "b46d3b0d0290a76debef46319aa994ed91046c3d662bd04dc279b0dde33fc953"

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
