cask "breakula" do
  version "0.1.2"
  sha256 "d127427e8f49bb8de3a3f4181b4ec1332627ba5f0d3e2826f7113267e5f0419c"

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
