cask "mountwatch" do
  version "0.2.4"
  sha256 "3eab1e4e7c433c40a0f4e70292ba2783957d9d86480fd08fb793e87e739244dd"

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
