class SteamMarket < Formula
  desc "Steam Community Market and Store AI connector CLI and MCP server"
  homepage "https://github.com/yingqing-dev/steam-market-connector"
  url "https://github.com/yingqing-dev/steam-market-connector/releases/download/v0.1.18/steam-market-darwin-arm64"
  version "0.1.18"
  sha256 "53dfa1f4bbc0b32f43e957bf4b14c4bafd51e9b1d4b104261659744c8b9bb243"
  license :cannot_represent

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "steam-market-darwin-arm64" => "steam-market"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/steam-market --version")
  end
end
