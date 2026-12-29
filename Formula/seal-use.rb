class SealUse < Formula
  desc "Seal tenant and Hose approval automation CLI"
  homepage "https://github.com/yunyingk/homebrew-tap"
  version "0.12.0"
  license "MIT"

  depends_on arch: :arm64
  depends_on :macos

  url "https://github.com/yunyingk/homebrew-tap/releases/download/seal-use-v#{version}/seal-use-darwin-arm64.tar.gz"
  sha256 "77e0fca8d28f8ff2cca41491e92fac089bbaeeaffe33280875bc77fdac0b5437"

  def install
    bin.install "seal-use-darwin-arm64" => "seal-use"
  end

  test do
    system "#{bin}/seal-use", "version"
  end
end
