cask "shotato" do
  version "0.1.9"
  sha256 "a9730ddea38fef718bf3f789192e99b10093491278407e0235a5abc9a3336a2d"

  url "https://github.com/isturiz/shotato/releases/download/v#{version}/Shotato-#{version}.zip"
  name "Shotato"
  desc "Takes screenshots and records the screen from the menu bar"
  homepage "https://github.com/isturiz/shotato"

  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "Shotato.app"

  uninstall quit:       "io.github.isturiz.shotato",
            login_item: "Shotato"

  zap trash: [
    "~/Library/Application Support/Shotato",
    "~/Library/Preferences/io.github.isturiz.shotato.plist",
  ]

  caveats <<~EOS
    Apple hasn't checked this app, so macOS stops it the first time. Allow it in:
      System Settings → Privacy & Security

    Then macOS asks for Screen Recording, which Shotato needs. Allow it, and open
    Shotato again. It asks for the microphone only if you turn it on in a recording.
  EOS
end
