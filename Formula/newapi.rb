class Newapi < Formula
  desc "CLI for managing New API instances, model routing, pricing, and usage"
  homepage "https://github.com/yingqing-dev/newapi-cli"
  url "https://github.com/yingqing-dev/newapi-cli/releases/download/v0.2.0/newapi-0.2.0-cli-darwin-arm64"
  version "0.2.0"
  sha256 "23029f2cb72e66f95be22c8ddba1a0012934d71b7c706fded7693b5f51678d11"
  license :cannot_represent

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "newapi-#{version}-cli-darwin-arm64" => "newapi"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/newapi version")
  end
end
