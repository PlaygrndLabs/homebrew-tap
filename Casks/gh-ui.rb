cask "gh-ui" do
  arch arm: "arm64", intel: "x64"

  version "0.27.0"
  sha256 arm:   "c52f5b21effdba8ec3835c9ada7063c923bfeca97e147baf9f180c2155f015a0",
         intel: "b3055fa9c908ff0ad46ef429f06b98f76431af11ca7e0958a155fbfa81f88941"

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
