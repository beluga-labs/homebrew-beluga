class BelugaServer < Formula
  desc "Run Claude Code across your projects, from your phone (the beluga command)"
  homepage "https://github.com/beluga-labs/beluga"
  version "3.16.2"
  license "MIT"

  livecheck do
    url :stable
    regex(/^v?(\d+(?:\.\d+)+)-mac$/i)
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/beluga-labs/beluga/releases/download/v#{version}-mac/beluga-server-darwin-arm64.tar.gz"
      sha256 "b9050bd37f78a4f030649c356a2319757827fa0c76213f05c5c8f0bb61f4192b"
    end
    on_intel do
      url "https://github.com/beluga-labs/beluga/releases/download/v#{version}-mac/beluga-server-darwin-x64.tar.gz"
      sha256 "d5d6e8ad693ff6a389328201d445b09d8e67bd29d3b6e6878d3693426d88e8c0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/beluga-labs/beluga/releases/download/v#{version}-mac/beluga-server-linux-arm64.tar.gz"
      sha256 "24323820b1b822e6ceade7248ba4cc4292adf7c1297ed702bdb8da83ae8ad468"
    end
    on_intel do
      url "https://github.com/beluga-labs/beluga/releases/download/v#{version}-mac/beluga-server-linux-x64.tar.gz"
      sha256 "0a1fb252773f592123b1b95327a7d952a23049bdf2e694b7b5b85fa75707e09f"
    end
  end

  def install
    # The bundle carries its own Node and modules: keep it whole, put its launcher on PATH.
    libexec.install Dir["*"]
    bin.install_symlink libexec/"bin/beluga"
  end

  def caveats
    <<~EOS
      Next: `beluga setup` (Claude sign-in, a project, your phone), or `beluga up` to just start it.
      Update with `brew upgrade beluga-server` (`beluga update` runs it for you).
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/beluga version")
  end
end
