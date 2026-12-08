cask "cubby" do
  version "1.2"
  sha256 "6f4318da27ab9a99cb3571167e44b096ec2f59710f108675006efce21893f00e"

  url "https://github.com/hammadmo/Cubby/releases/download/v#{version}/Cubby.zip"
  name "Cubby"
  desc "Menu bar organizer that hides menu bar apps and opens them from a bar"
  homepage "https://github.com/hammadmo/Cubby"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :golden_gate

  app "Cubby.app"

  # Quitting Cubby brings every hidden menu bar icon back.
  uninstall quit: "com.idrmido.cubby"

  zap trash: [
    "~/Library/Application Support/Cubby",
    "~/Library/Preferences/com.idrmido.cubby.plist",
    "~/Library/Saved Application State/com.idrmido.cubby.savedState",
  ]

  caveats <<~EOS
    Cubby must stay in /Applications: macOS only lets it hide menu bar icons
    for apps there. Don't install it with --appdir.

    On first launch, allow Cubby in System Settings > Privacy & Security >
    Accessibility. It uses Accessibility to see menu bar icons and open
    their menus; it doesn't record your screen.
  EOS
end
