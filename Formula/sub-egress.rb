class SubEgress < Formula
  desc "Modern outbound gateway and multi-core subscription aggregation CLI"
  homepage "https://github.com/yingqing-dev/sub-egress"
  url "https://github.com/yingqing-dev/sub-egress/releases/download/v2.4.1/sub-egress-cli-darwin-arm64"
  version "2.4.1"
  sha256 "898cacfb66904c8b5de71a862508e314e63260f09645091f96a4985958f06346"
  license :cannot_represent

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "sub-egress-cli-darwin-arm64" => "sub-egress"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sub-egress version")
  end
end
