# Homebrew formula template for Mullion.
# The release workflow substitutes v2.5.1, 2.5.1, a4cd3d1683e1b67e621959d800352afac8ab9b1f67f55aa03968c46b96ebc276, 44c47884710a99415fa1461e81cdb101d2632fdcb4df6a3b25f5169c7cac51c3
# and pushes the result to the anabiiil/homebrew-tap repository as
# Formula/mullion.rb — do not edit the generated copy by hand.
class Mullion < Formula
  desc "PHP version manager & local dev server (Caddy, MySQL, .test domains, HTTPS)"
  homepage "https://github.com/anabiiil/mullion"
  version "2.5.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/anabiiil/mullion/releases/download/v2.5.1/mullion-v2.5.1-darwin-arm64.tar.gz"
      sha256 "a4cd3d1683e1b67e621959d800352afac8ab9b1f67f55aa03968c46b96ebc276"
    else
      url "https://github.com/anabiiil/mullion/releases/download/v2.5.1/mullion-v2.5.1-darwin-amd64.tar.gz"
      sha256 "44c47884710a99415fa1461e81cdb101d2632fdcb4df6a3b25f5169c7cac51c3"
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
