cask "breakula" do
  version "0.1.1"
  sha256 "116203e719f9fa4e77d2bcfdfbc8c115409f4ae53e0ab4639c4905eaf103fc4e"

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
