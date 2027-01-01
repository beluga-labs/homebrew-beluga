class BelugaServer < Formula
  desc "Run Claude Code across your projects, from your phone (the beluga command)"
  homepage "https://github.com/beluga-labs/beluga"
  version "3.16.4"
  license "MIT"

  livecheck do
    url :stable
    regex(/^v?(\d+(?:\.\d+)+)-mac$/i)
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/beluga-labs/beluga/releases/download/v#{version}-mac/beluga-server-darwin-arm64.tar.gz"
      sha256 "5f88574f77f0b1d7fc59469fffc82fe76b000714fa9629c4323ae5392c6c3b9e"
    end
    on_intel do
      url "https://github.com/beluga-labs/beluga/releases/download/v#{version}-mac/beluga-server-darwin-x64.tar.gz"
      sha256 "dc88a68c6d2e9d1d60a287f88b347642e9c96e284a3c646b0d607a16991fb7b5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/beluga-labs/beluga/releases/download/v#{version}-mac/beluga-server-linux-arm64.tar.gz"
      sha256 "8a4925647a86fa4b6686736717abe766691793fa432f192200a422ed36b9771c"
    end
    on_intel do
      url "https://github.com/beluga-labs/beluga/releases/download/v#{version}-mac/beluga-server-linux-x64.tar.gz"
      sha256 "6ef398ea57c957db3c1f6dda2e390d52358cdb0e72e1b7a5dc1704d20ad165ed"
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
