# Homebrew formula template for Mullion.
# The release workflow substitutes v2.8.0, 2.8.0, 7c84b68fb84f944a5d088cbaf61bfac0afbdf41f8fdbe77af2eb37c5636eef5b, 0e08e7134d091237f4357f3e7c8eaf705b2fc6a9f7de0d6c08c9e8bbb9b26291
# and pushes the result to the anabiiil/homebrew-tap repository as
# Formula/mullion.rb — do not edit the generated copy by hand.
class Mullion < Formula
  desc "PHP version manager & local dev server (Caddy, MySQL, .test domains, HTTPS)"
  homepage "https://github.com/anabiiil/mullion"
  version "2.8.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/anabiiil/mullion/releases/download/v2.8.0/mullion-v2.8.0-darwin-arm64.tar.gz"
      sha256 "7c84b68fb84f944a5d088cbaf61bfac0afbdf41f8fdbe77af2eb37c5636eef5b"
    else
      url "https://github.com/anabiiil/mullion/releases/download/v2.8.0/mullion-v2.8.0-darwin-amd64.tar.gz"
      sha256 "0e08e7134d091237f4357f3e7c8eaf705b2fc6a9f7de0d6c08c9e8bbb9b26291"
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
