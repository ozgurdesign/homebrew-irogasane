cask "irogasane" do
  version "1.1"
  sha256 "f4b5efbd031b2f921cf624ddb1dbd065a7b2e7e979571e1d1f008263b7dcea3a"

  url "https://github.com/ozgurdesign/irogasane/releases/download/v#{version}/Irogasane-#{version}.dmg"
  name "Irogasane"
  desc "Build colour palettes, scales and themes, and check contrast"
  homepage "https://irogasane.com/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sequoia

  app "Irogasane.app"

  zap trash: "~/Library/Containers/com.irogasane.app"

  caveats <<~EOS
    Irogasane is not notarized yet. The first time you open it, macOS blocks it.
    Go to System Settings, Privacy & Security, and click Open Anyway.
    Requires macOS 15.5 or later.
  EOS
end
