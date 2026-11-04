cask "irogasane" do
  version "1.1"
  sha256 "a277b52752b52192db618748f0a932f7f845dcae31914bc1c2ce4472c4af3759"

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
