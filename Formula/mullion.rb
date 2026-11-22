# Homebrew formula template for Mullion.
# The release workflow substitutes v2.6.0, 2.6.0, 61e94faaaa4d5257febbb9539c4164eeeab776a8d6c91c37892de7fa0c1f9ffe, 1ab526f7b1a8fc76be8a836e45affd3c05b5ae571a57b4028cbb612aeff29451
# and pushes the result to the anabiiil/homebrew-tap repository as
# Formula/mullion.rb — do not edit the generated copy by hand.
class Mullion < Formula
  desc "PHP version manager & local dev server (Caddy, MySQL, .test domains, HTTPS)"
  homepage "https://github.com/anabiiil/mullion"
  version "2.6.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/anabiiil/mullion/releases/download/v2.6.0/mullion-v2.6.0-darwin-arm64.tar.gz"
      sha256 "61e94faaaa4d5257febbb9539c4164eeeab776a8d6c91c37892de7fa0c1f9ffe"
    else
      url "https://github.com/anabiiil/mullion/releases/download/v2.6.0/mullion-v2.6.0-darwin-amd64.tar.gz"
      sha256 "1ab526f7b1a8fc76be8a836e45affd3c05b5ae571a57b4028cbb612aeff29451"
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
