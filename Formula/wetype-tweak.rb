class WetypeTweak < Formula
  desc "Lightweight native macOS arm64 tweak for WeType voice personal dictionary and audio recovery"
  homepage "https://github.com/yingqing-dev/wetype-tweak-mac-arm64"
  url "https://github.com/yingqing-dev/wetype-tweak-mac-arm64/releases/download/v0.1.0/wetype-tweak-darwin-arm64.tar.gz"
  version "0.1.0"
  sha256 "e5378a51173cbe95dd69477e2c86c6e1aabd3c0ed13704f89db2b32f3e9c4543"
  license :cannot_represent

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "wetype-tweak"
  end

  test do
    assert_match "wetype-tweak #{version}", shell_output("#{bin}/wetype-tweak version")
  end
end
