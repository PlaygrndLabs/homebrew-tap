cask "gh-ui" do
  arch arm: "arm64", intel: "x64"

  version "0.28.2"
  sha256 arm:   "40622f0dfb4fe77954a5a21adc0c3accfa10f27e67725d381de08864d01575f8",
         intel: "d065b3fde5cb2e7b6fe517a663e1d1bae63f257b366afe6c6a28c1daa64dbd6d"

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
