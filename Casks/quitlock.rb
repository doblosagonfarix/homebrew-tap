cask "quitlock" do
  version "1.0.0"
  sha256 "acd8c403b8cea00c089a33ce5ea12a7436156cbd051ec701b0ac16654602f7e8"

  url "https://github.com/doblosagonfarix/QuitLock/releases/download/v#{version}/QuitLock.zip"
  name "QuitLock"
  desc "Menu bar app that stops Cmd+Q from quitting apps by accident"
  homepage "https://github.com/doblosagonfarix/QuitLock"

  depends_on macos: ">= :ventura"

  app "QuitLock.app"

  # The app is not notarized; remove the quarantine flag so it opens normally.
  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/QuitLock.app"]
  end

  uninstall quit: "io.github.quitlock"

  zap trash: "~/Library/Preferences/io.github.quitlock.plist"
end
