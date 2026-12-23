class BelugaServer < Formula
  desc "Run Claude Code across your projects, from your phone (the beluga command)"
  homepage "https://github.com/beluga-labs/beluga"
  version "3.15.2"
  license "MIT"

  livecheck do
    url :stable
    regex(/^v?(\d+(?:\.\d+)+)-mac$/i)
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/beluga-labs/beluga/releases/download/v#{version}-mac/beluga-server-darwin-arm64.tar.gz"
      sha256 "4f3bc06fbf14d22b4a0a804b9947d49654a659b255e05ed918bdc6fe83acde46"
    end
    on_intel do
      url "https://github.com/beluga-labs/beluga/releases/download/v#{version}-mac/beluga-server-darwin-x64.tar.gz"
      sha256 "e1505c6b8f33d321d87b743ca291e223694c1c26d24c0111b1ce62d33337f165"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/beluga-labs/beluga/releases/download/v#{version}-mac/beluga-server-linux-arm64.tar.gz"
      sha256 "a72b48dc3875832990c53c8b13b0cb55f13cc76ebd8b3b207aeefa33f993d25c"
    end
    on_intel do
      url "https://github.com/beluga-labs/beluga/releases/download/v#{version}-mac/beluga-server-linux-x64.tar.gz"
      sha256 "57773d4592acbeb02d66e6fda1b87b39f03c9cf19de7f8f1920f0bd0d9933348"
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
