class BelugaServer < Formula
  desc "Run Claude Code across your projects, from your phone (the beluga command)"
  homepage "https://github.com/beluga-labs/beluga"
  version "3.15.1"
  license "MIT"

  livecheck do
    url :stable
    regex(/^v?(\d+(?:\.\d+)+)-mac$/i)
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/beluga-labs/beluga/releases/download/v#{version}-mac/beluga-server-darwin-arm64.tar.gz"
      sha256 "dc8a63e85ffc5bc5843593e172a609976585d650268f7dfb3cc33f09c9b2a3c3"
    end
    on_intel do
      url "https://github.com/beluga-labs/beluga/releases/download/v#{version}-mac/beluga-server-darwin-x64.tar.gz"
      sha256 "5abd40aedd9ddd66f81e360fdcc4af979f66875f2a6a6c028fcd9f9ccd0d0840"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/beluga-labs/beluga/releases/download/v#{version}-mac/beluga-server-linux-arm64.tar.gz"
      sha256 "5490b2c8a4caeceadb0c33f6dea36c4fb67c60aaae63b9559550eb565820bb6f"
    end
    on_intel do
      url "https://github.com/beluga-labs/beluga/releases/download/v#{version}-mac/beluga-server-linux-x64.tar.gz"
      sha256 "8777bb85611afa26de781f0123e0022edd00f6be462e499fbd55fb8013e7d7a6"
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
