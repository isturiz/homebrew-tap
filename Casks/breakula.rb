cask "breakula" do
  version "0.1.3"
  sha256 "61f934f9d04e6acb5b3a80a91b43e9f0144925a6f96287ada61c53585bea88bd"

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
