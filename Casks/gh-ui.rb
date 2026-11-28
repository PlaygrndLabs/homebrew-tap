cask "gh-ui" do
  arch arm: "arm64", intel: "x64"

  version "0.28.0"
  sha256 arm:   "43c3706b6ed07abd8f4f22ef64961f04e5a9d1d167a99bab7b3bcb94f2da7dd4",
         intel: "6ebd9b3acb23c6278186fa46ec52bc0305d2a1b7de165c27babd6339480b9ce8"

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
