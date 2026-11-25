# Homebrew formula template. Lives in a tap (homebrew-tokenpylon); URLs and
# sha256 values are filled by scripts/release.sh from dist/checksums.txt.
class Tokenpylon < Formula
  desc "TokenPylon collector: LLM API call metadata, local usage page, shared price evidence"
  homepage "https://tokenpylon.com/docs"
  version "0.6.37"
  license :cannot_represent

  livecheck do
    url "https://github.com/AndrewFribush/tokenpylon-releases/releases/latest/download/latest.txt"
    regex(/(\d+\.\d+\.\d+)/)
  end

  on_macos do
    on_arm do
      url "https://github.com/AndrewFribush/tokenpylon-releases/releases/download/v0.6.37/tokenpylon_0.6.37_darwin_arm64.tar.gz"
      sha256 "d157c2be8313613e5453dbb946672d18c6108fdf7243013459d95c40be11e742"
    end
    on_intel do
      url "https://github.com/AndrewFribush/tokenpylon-releases/releases/download/v0.6.37/tokenpylon_0.6.37_darwin_amd64.tar.gz"
      sha256 "b2bedfe8140ac22d6b09812eff09f721b07e3e1663ab27d3e5ea7f52ec16739a"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/AndrewFribush/tokenpylon-releases/releases/download/v0.6.37/tokenpylon_0.6.37_linux_arm64.tar.gz"
      sha256 "0e4d815e6ebadcb51e9a7ada4d2b22f141ed0110a036e0f6005150798accaf42"
    end
    on_intel do
      url "https://github.com/AndrewFribush/tokenpylon-releases/releases/download/v0.6.37/tokenpylon_0.6.37_linux_amd64.tar.gz"
      sha256 "a4f60bcb7632d6fc891ab477cba39cb13f47694379ccf42da8bc1ee86fff315e"
    end
  end

  def install
    bin.install "tokenpylon"
  end

  service do
    run [opt_bin/"tokenpylon", "serve"]
    keep_alive true
    log_path var/"log/tokenpylon.log"
    error_log_path var/"log/tokenpylon.log"
  end

  test do
    assert_match "tokenpylon", shell_output("#{bin}/tokenpylon version")
  end
end
