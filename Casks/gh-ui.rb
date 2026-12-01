cask "gh-ui" do
  arch arm: "arm64", intel: "x64"

  version "0.29.2"
  sha256 arm:   "f713e3ccc89c527e4ceafd815bd888b12dacc3ae8a4d7c503568a0079f7f3e92",
         intel: "26a9320a7fa1bb6b30dee9f21423fe3dce8a4615cad229f8071a237bcfd26c83"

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
