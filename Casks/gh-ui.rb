cask "gh-ui" do
  arch arm: "arm64", intel: "x64"

  version "0.30.0"
  sha256 arm:   "522dcb7f77ead27e375efa4a97d8f16e11309fb834ce696bf55cec8525ee5afc",
         intel: "04ea9b81529c4fe7c25e85fe7e4b0a79ab9a1458cf73e5af959622e4e83d7a69"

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
