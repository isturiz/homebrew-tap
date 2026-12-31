cask "breakula" do
  version "0.1.0"
  sha256 "589b8196ca83025216c67e075d0fc307867916b55893d332d5793e6217e2674a"

  url "https://github.com/isturiz/breakula/releases/download/v#{version}/Breakula-#{version}.zip"
  name "Breakula"
  desc "Reminds you of breaks from the menu bar"
  homepage "https://github.com/isturiz/breakula"

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Breakula.app"

  uninstall quit:       "io.github.isturiz.breakula",
            login_item: "Breakula"

  zap trash: "~/Library/Preferences/io.github.isturiz.breakula.plist"

  caveats <<~EOS
    Apple hasn't checked this app, so macOS stops it the first time. Allow it in:
      System Settings → Privacy & Security
  EOS
end
