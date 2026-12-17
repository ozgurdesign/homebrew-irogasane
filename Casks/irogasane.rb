cask "irogasane" do
  version "1.2"
  sha256 "02ca4c6e4efb8e98c65a835ac214b55c0ba3baa610cf4b8a1559368ec592b1bb"

  url "https://github.com/ozgurdesign/irogasane/releases/download/v#{version}/Irogasane-#{version}.dmg"
  name "Irogasane"
  desc "Build colour palettes, scales and themes, and check contrast"
  homepage "https://irogasane.com/"

  livecheck do
    url "https://irogasane.com/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: ">= :sequoia"

  app "Irogasane.app"

  zap trash: [
    "~/Library/Containers/com.irogasane.app",
    "~/Library/Preferences/com.irogasane.app.plist",
  ]
end
