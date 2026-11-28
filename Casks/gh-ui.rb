cask "gh-ui" do
  arch arm: "arm64", intel: "x64"

  version "0.27.2"
  sha256 arm:   "d28ca635cde6b088bef3a0b285ab72fe4c4e51df212c089b5ceacce8341e9ec4",
         intel: "d6b431b15e40fca54507c326a39c8d1d6c0c9d316ed634fcfe5fc9eff3e1568e"

  url "https://github.com/PlaygrndLabs/gh-ui/releases/download/v#{version}/GitHub-UI-#{arch}.dmg"
  name "GitHub UI"
  desc "GitHub client with a built-in code review agent"
  homepage "https://github.com/PlaygrndLabs/gh-ui"

  depends_on :macos

  # The bundle keeps its build name inside; this is the name people see in Applications and Spotlight.
  app "gh-ui.app", target: "GitHub UI.app"

  # GitHub UI is distributed outside Apple's notarization service.
  postflight do
    system_command "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "#{appdir}/GitHub UI.app"]
  end
end
