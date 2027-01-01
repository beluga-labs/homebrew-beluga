cask "beluga" do
  version "3.16.2"
  sha256 "809c7e86979892f0050e0b16e3bcb1bb15de671cb1be927470a0c203d2bc91e8"

  url "https://github.com/beluga-labs/beluga/releases/download/v#{version}-mac/Beluga_#{version}_aarch64.dmg"
  name "Beluga"
  desc "Run Claude Code across your projects, one worktree per task"
  homepage "https://github.com/beluga-labs/beluga"

  livecheck do
    url :url
    regex(/^v?(\d+(?:\.\d+)+)-mac$/i)
    strategy :github_latest
  end

  # The app updates itself (Settings › Updates); `brew upgrade --greedy` also does.
  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :monterey

  app "Beluga.app"

  zap trash: [
    "~/.beluga",
    "~/Library/Application Support/io.github.kayraucklnc.beluga",
    "~/Library/Caches/io.github.kayraucklnc.beluga",
    "~/Library/Preferences/io.github.kayraucklnc.beluga.plist",
    "~/Library/Saved Application State/io.github.kayraucklnc.beluga.savedState",
    "~/Library/WebKit/io.github.kayraucklnc.beluga",
  ]

  caveats <<~EOS
    Beluga isn't notarized by Apple yet, so macOS stops its first launch.
    Open it once, then go to System Settings › Privacy & Security and click Open Anyway.
  EOS
end
