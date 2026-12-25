# Homebrew formula template. Lives in a tap (homebrew-tokenpylon); URLs and
# sha256 values are filled by scripts/release.sh from dist/checksums.txt.
class Tokenpylon < Formula
  desc "TokenPylon collector: LLM API call metadata, local usage page, shared price evidence"
  homepage "https://tokenpylon.com/docs"
  version "0.7.1"
  license :cannot_represent

  livecheck do
    url "https://github.com/AndrewFribush/tokenpylon-releases/releases/latest/download/latest.txt"
    regex(/(\d+\.\d+\.\d+)/)
  end

  on_macos do
    on_arm do
      url "https://github.com/AndrewFribush/tokenpylon-releases/releases/download/v0.7.1/tokenpylon_0.7.1_darwin_arm64.tar.gz"
      sha256 "04cfab2522f3cb028a73510c640ab9feb03e0d1267941469244ab5f3651faeff"
    end
    on_intel do
      url "https://github.com/AndrewFribush/tokenpylon-releases/releases/download/v0.7.1/tokenpylon_0.7.1_darwin_amd64.tar.gz"
      sha256 "5cb532adedd99d745f9a4ee3d61420b0c83eb1e676881478d7313fd1d8e200bc"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/AndrewFribush/tokenpylon-releases/releases/download/v0.7.1/tokenpylon_0.7.1_linux_arm64.tar.gz"
      sha256 "2e373acdf2dac19321ee6cb8ba76c2ef9c3b336b848273193e37bf569e9a64fd"
    end
    on_intel do
      url "https://github.com/AndrewFribush/tokenpylon-releases/releases/download/v0.7.1/tokenpylon_0.7.1_linux_amd64.tar.gz"
      sha256 "25be86306a602a6f1b8fc70022c391b36589fdc17d4380ec70b18758d8509d71"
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
