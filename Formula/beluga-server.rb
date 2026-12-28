class BelugaServer < Formula
  desc "Run Claude Code across your projects, from your phone (the beluga command)"
  homepage "https://github.com/beluga-labs/beluga"
  version "3.16.0"
  license "MIT"

  livecheck do
    url :stable
    regex(/^v?(\d+(?:\.\d+)+)-mac$/i)
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/beluga-labs/beluga/releases/download/v#{version}-mac/beluga-server-darwin-arm64.tar.gz"
      sha256 "090c8fe6988607945df8de70cd8b84ae7581756c76d5ddce0aec827bd4533abe"
    end
    on_intel do
      url "https://github.com/beluga-labs/beluga/releases/download/v#{version}-mac/beluga-server-darwin-x64.tar.gz"
      sha256 "408b2d4fe31d33e62b55adf2c290dc9e2ffb9787cbdae7d3a46d3005a8c69a7f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/beluga-labs/beluga/releases/download/v#{version}-mac/beluga-server-linux-arm64.tar.gz"
      sha256 "c9330d50c7fed2755f1bf114a32cd0a5957dab6479a127c4cb9862a1ff0b527e"
    end
    on_intel do
      url "https://github.com/beluga-labs/beluga/releases/download/v#{version}-mac/beluga-server-linux-x64.tar.gz"
      sha256 "4162a5fc123f21eedb7ce5ce970fb3b74cde9ca2ef088adfd5d712de64ec6e0f"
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
