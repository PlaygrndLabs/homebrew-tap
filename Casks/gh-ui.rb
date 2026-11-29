cask "gh-ui" do
  arch arm: "arm64", intel: "x64"

  version "0.28.1"
  sha256 arm:   "7461717a0d14278ea7e086544ef4a9d6ab260b60ec68876f21bb5519be8b60cf",
         intel: "e5d15ee51a85563f4aa36690930b18cb479c097f5b07940d5bd3a9bcf6548792"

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
