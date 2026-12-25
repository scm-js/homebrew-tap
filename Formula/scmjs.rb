# The formula for a tap (github.com/scm-js/homebrew-tap, Formula/scmjs.rb): `brew install scm-js/tap/scmjs`.
# It installs the release's single executable, Node inside it; nothing is built and no bottle is needed.
class Scmjs < Formula
  desc "StarCraft: Brood War maps, replays and bots from the command line"
  homepage "https://docs.scmjs.dev/cli/"
  version "0.22.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/scm-js/scm-js/releases/download/v0.22.0/scmjs-cli-macos-arm64.tar.gz"
      sha256 "1d892531e5095c10f01dec5f4240edb08ecd6010f7236939aa2f9481dbb4e5c7"
    end
    on_intel do
      url "https://github.com/scm-js/scm-js/releases/download/v0.22.0/scmjs-cli-macos-x64.tar.gz"
      sha256 "182dc2c223848c2fd8dd6f9ce26fcc3de05bb55ff1901ac349dd7e06186acde6"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/scm-js/scm-js/releases/download/v0.22.0/scmjs-cli-linux-x64.tar.gz"
      sha256 "e5348f94884344957860a5093ed9039ddd394223d6965c5c71e1610560946fd5"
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
