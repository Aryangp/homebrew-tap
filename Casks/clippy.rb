cask "clippy" do
  version "1.0.1"
  sha256 "4b614af91241d9e09dced3573d7b4a949649a01089ec7bd5a62cadcb7819623f"

  url "https://github.com/Aryangp/Clippy/releases/download/v#{version}/Clippy-#{version}.zip"
  name "Clippy"
  desc "Menu bar clipboard history manager"
  homepage "https://github.com/Aryangp/Clippy"

  depends_on macos: ">= :tahoe"

  app "Clippy.app"

  zap trash: [
    "~/Library/Application Support/Clippy",
    "~/Library/Preferences/com.aryangp.clippy.plist",
  ]

  caveats <<~EOS
    Clippy is not notarized by Apple. On first launch, allow it in
    System Settings → Privacy & Security → "Open Anyway", or run:
      xattr -dr com.apple.quarantine /Applications/Clippy.app

    Clippy needs Accessibility permission to paste
    (System Settings → Privacy & Security → Accessibility).
    After updating, remove and re-add Clippy there.
  EOS
end
