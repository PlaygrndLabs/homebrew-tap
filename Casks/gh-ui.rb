cask "gh-ui" do
  arch arm: "arm64", intel: "x64"

  version "0.29.0"
  sha256 arm:   "b29ad585a5a72501933b893ef617e727dd34677e4f7aaec1bf1f18bc3659b64d",
         intel: "5c82c389c1cd2a1bcf5868d6cdb172c3c93ce199cc5220214a631279b47f8610"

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
