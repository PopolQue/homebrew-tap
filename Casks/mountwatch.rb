cask "mountwatch" do
  version "0.3.0"
  sha256 "a4b800225d320b60dee71917fc718a771c14c3571ee5e3588a0aa5d44a68c13a"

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
