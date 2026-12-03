# The formula for a tap (github.com/scm-js/homebrew-tap, Formula/scmjs.rb): `brew install scm-js/tap/scmjs`.
# It installs the release's single executable, Node inside it; nothing is built and no bottle is needed.
class Scmjs < Formula
  desc "StarCraft: Brood War maps, replays and bots from the command line"
  homepage "https://docs.scmjs.dev/cli/"
  version "0.20.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/scm-js/scm-js/releases/download/v0.20.0/scmjs-cli-macos-arm64.tar.gz"
      sha256 "29eaaf54a7723dca574b24cc1a03665971506cb862bde67dd4a86df54ecf4cbf"
    end
    on_intel do
      url "https://github.com/scm-js/scm-js/releases/download/v0.20.0/scmjs-cli-macos-x64.tar.gz"
      sha256 "2a179a0f0be51eeee4e3a3fe3b99c8e9652731e535f987d45130be4c57f8baea"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/scm-js/scm-js/releases/download/v0.20.0/scmjs-cli-linux-x64.tar.gz"
      sha256 "c5601005008f1dd1b64e4f5bb346124c25e27418c18ca06c9f6ee66e37d8cd15"
    end
  end

  livecheck do
    url :stable
    strategy :github_latest
  end

  def install
    bin.install "scmjs"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/scmjs --version")
  end
end
