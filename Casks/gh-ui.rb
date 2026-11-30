cask "gh-ui" do
  arch arm: "arm64", intel: "x64"

  version "0.29.1"
  sha256 arm:   "ff3169c17935869ffed16876cc2f147eb0fd3ef1eebd8d7d2df063771ff17d7f",
         intel: "dd1fac2c09031189540f4f95e5c37b212a5e52fafbb25ebbb6e4cc4d601d88c2"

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
