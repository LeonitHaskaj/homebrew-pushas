cask "pushas" do
  version "0.4.0"
  sha256 "375f2ce337ada2ef630df85652af54977203d64b1b88ffc021d3a53fa4aae00d"

  url "https://github.com/LeonitHaskaj/PushAs-releases/releases/download/v#{version}/PushAs_#{version}_universal.dmg",
      verified: "github.com/LeonitHaskaj/PushAs-releases/"
  name "PushAs"
  desc "Use several GitHub accounts without switching"
  homepage "https://pushas.leonithaskaj1.workers.dev/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on :macos

  app "PushAs.app"

  # Not ~/Library/Application Support/pushas: ~/.gitconfig includes files from
  # it, so deleting it would break Git's identities.
  zap trash: [
    "~/Library/Caches/com.pushas.desktop",
    "~/Library/WebKit/com.pushas.desktop",
  ]

  caveats <<~EOS
    PushAs isn't notarized by Apple yet. If macOS refuses to open it, allow it
    in System Settings > Privacy & Security.

    Before uninstalling, use Settings > Remove PushAs's config in the app.
  EOS
end
