cask "gh-ui" do
  arch arm: "arm64", intel: "x64"

  version "0.27.1"
  sha256 arm:   "c639071d728726d0868d01d8271d4932e6429ac10fbbed578ede31ef4a0dc0fc",
         intel: "c098c04e4d4842fd76ac4b15687eb74d6ce4321ed89e8385da85487fb1468000"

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
