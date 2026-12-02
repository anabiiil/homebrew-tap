# Homebrew formula template for Mullion.
# The release workflow substitutes v2.7.0, 2.7.0, d8ad2dc0db52bc250fead88ebcf61dd5497163cff52b8ae898c7bf4bf513f0c2, 00f3ddc1961e258f854d7cb98f98e210c37152c83482b070f2c56b8608772fa9
# and pushes the result to the anabiiil/homebrew-tap repository as
# Formula/mullion.rb — do not edit the generated copy by hand.
class Mullion < Formula
  desc "PHP version manager & local dev server (Caddy, MySQL, .test domains, HTTPS)"
  homepage "https://github.com/anabiiil/mullion"
  version "2.7.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/anabiiil/mullion/releases/download/v2.7.0/mullion-v2.7.0-darwin-arm64.tar.gz"
      sha256 "d8ad2dc0db52bc250fead88ebcf61dd5497163cff52b8ae898c7bf4bf513f0c2"
    else
      url "https://github.com/anabiiil/mullion/releases/download/v2.7.0/mullion-v2.7.0-darwin-amd64.tar.gz"
      sha256 "00f3ddc1961e258f854d7cb98f98e210c37152c83482b070f2c56b8608772fa9"
    end
  end

  def install
    bin.install "mullion"
  end

  def caveats
    <<~EOS
      Set up the full stack (Caddy, latest PHP, Composer, MySQL, phpMyAdmin) with:
        mullion setup
      Then open a NEW terminal so the PATH changes take effect.
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/mullion --version")
  end
end
