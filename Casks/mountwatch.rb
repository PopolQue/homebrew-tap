cask "mountwatch" do
  version "0.4.1"
  sha256 "5ccb139cce08370ace309db304be7ef535f05f821faa3be7a5b7215dd9d2192e"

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
  binary "#{appdir}/MountWatch.app/Contents/MacOS/mountwatch-cli", target: "mountwatch"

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
