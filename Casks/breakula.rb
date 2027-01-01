cask "breakula" do
  version "0.1.4"
  sha256 "eac39c9f714a1c35ea0ea0a98459268ee1241d12aeeb37ed9f5e9ac1f41f7944"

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
