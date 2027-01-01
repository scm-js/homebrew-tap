# The formula for a tap (github.com/scm-js/homebrew-tap, Formula/scmjs.rb): `brew install scm-js/tap/scmjs`.
# It installs the release's single executable, Node inside it; nothing is built and no bottle is needed.
class Scmjs < Formula
  desc "StarCraft: Brood War maps, replays and bots from the command line"
  homepage "https://docs.scmjs.dev/cli/"
  version "0.23.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/scm-js/scm-js/releases/download/v0.23.0/scmjs-cli-macos-arm64.tar.gz"
      sha256 "21b58f67a7fc5da764479fc166c1eee5cbdfedf694d4c3e8afef669f30185178"
    end
    on_intel do
      url "https://github.com/scm-js/scm-js/releases/download/v0.23.0/scmjs-cli-macos-x64.tar.gz"
      sha256 "040320d3078513e5d822aa7c23540f13b0b14623de0d344bf9d9f52f931d039d"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/scm-js/scm-js/releases/download/v0.23.0/scmjs-cli-linux-x64.tar.gz"
      sha256 "459fd8b37be88f327dccc42e1bcc3812fa42af7535937d5d90c25646f8503aa1"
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
