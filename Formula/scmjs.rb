# The formula for a tap (github.com/scm-js/homebrew-tap, Formula/scmjs.rb): `brew install scm-js/tap/scmjs`.
# It installs the release's single executable, Node inside it; nothing is built and no bottle is needed.
class Scmjs < Formula
  desc "StarCraft: Brood War maps, replays and bots from the command line"
  homepage "https://docs.scmjs.dev/cli/"
  version "0.21.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/scm-js/scm-js/releases/download/v0.21.0/scmjs-cli-macos-arm64.tar.gz"
      sha256 "99e694a39e0b24a25d0422a8719ecbece452a931bf7fea6238d1f3693898ca72"
    end
    on_intel do
      url "https://github.com/scm-js/scm-js/releases/download/v0.21.0/scmjs-cli-macos-x64.tar.gz"
      sha256 "aac6dafcf3a44c1bf0a3c081ad20eb1e11f03bbbb615b285812cea62aaf2e971"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/scm-js/scm-js/releases/download/v0.21.0/scmjs-cli-linux-x64.tar.gz"
      sha256 "2205cbac35f06737a1c1c7c1f81e2f86c0b45712beb6e31d979b9cdd5e54ab8c"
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
