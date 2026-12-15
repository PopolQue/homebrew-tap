cask "mountwatch" do
  version "0.2.3"
  sha256 "424e320dc0fe17585c4f2e388c64ba02269ae794d22820bed4c606ac2f80d60a"

  url "https://github.com/PopolQue/MountWatch/releases/download/v#{version}/MountWatch-#{version}-universal.zip"
  name "MountWatch"
  desc "Zero-sudo menu bar monitor for hidden macOS fsck checks and USB hub diagnostics"
  homepage "https://github.com/PopolQue/MountWatch"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sequoia

  app "MountWatch.app"

  uninstall quit: "io.github.popolque.MountWatch"

  zap trash: [
    "~/Library/Application Support/MountWatch",
    "~/Library/Preferences/io.github.popolque.MountWatch.plist",
  ]

  caveats <<~EOS
    MountWatch is ad-hoc signed rather than notarized with a paid Apple Developer ID.
    If macOS blocks first launch, click Open Anyway in System Settings -> Privacy & Security,
    or remove the quarantine attribute:
      xattr -dr com.apple.quarantine /Applications/MountWatch.app
  EOS
end
