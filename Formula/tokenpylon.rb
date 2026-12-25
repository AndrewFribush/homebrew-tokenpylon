# Homebrew formula template. Lives in a tap (homebrew-tokenpylon); URLs and
# sha256 values are filled by scripts/release.sh from dist/checksums.txt.
class Tokenpylon < Formula
  desc "TokenPylon collector: LLM API call metadata, local usage page, shared price evidence"
  homepage "https://tokenpylon.com/docs"
  version "0.7.0"
  license :cannot_represent

  livecheck do
    url "https://github.com/AndrewFribush/tokenpylon-releases/releases/latest/download/latest.txt"
    regex(/(\d+\.\d+\.\d+)/)
  end

  on_macos do
    on_arm do
      url "https://github.com/AndrewFribush/tokenpylon-releases/releases/download/v0.7.0/tokenpylon_0.7.0_darwin_arm64.tar.gz"
      sha256 "038facefff81518e296f2cd44a1f5fa263ed0b83c96cd7889b7bd4fee412f831"
    end
    on_intel do
      url "https://github.com/AndrewFribush/tokenpylon-releases/releases/download/v0.7.0/tokenpylon_0.7.0_darwin_amd64.tar.gz"
      sha256 "592ae1ea7ed549c2f2298bd67528372b3d79b6639f883ba89ab936f962315039"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/AndrewFribush/tokenpylon-releases/releases/download/v0.7.0/tokenpylon_0.7.0_linux_arm64.tar.gz"
      sha256 "93ae66d8b5338eec412daf2d06dae443f71bd119b97deb3322d5c747b5621988"
    end
    on_intel do
      url "https://github.com/AndrewFribush/tokenpylon-releases/releases/download/v0.7.0/tokenpylon_0.7.0_linux_amd64.tar.gz"
      sha256 "6e114ca5fcee50ebb60fcbe362f5cd8ac6a7fda6c5abd6588e6d4b1fd734c392"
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
