class Qtgmc < Formula
  desc "Deinterlace videos the QTGMC way, without AviSynth or VapourSynth"
  homepage "https://github.com/nico579/qtgmc-rs"
  license "GPL-2.0-only"

  livecheck do
    url :stable
    strategy :github_latest
  end

  depends_on "ffmpeg"

  on_macos do
    on_arm do
      url "https://github.com/nico579/qtgmc-rs/releases/download/v0.4.1/qtgmc-macos-arm64.zip"
      sha256 "5ef24f0a1c2adb1b15ae48ef23ce6233b44f8daa59a9bedc3f7c3e6c7d2b5956"
    end
    on_intel do
      url "https://github.com/nico579/qtgmc-rs/releases/download/v0.4.1/qtgmc-macos-x86_64.zip"
      sha256 "582a1226601011c188e90bee5317b0cfda07c38c2b98e8916c343867c7e17fdb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nico579/qtgmc-rs/releases/download/v0.4.1/qtgmc-linux-arm64.tar.gz"
      sha256 "9a85144726fbad423ba472ae959be9d3817310d9e4cf48fdc07b121ebf318f82"
    end
    on_intel do
      url "https://github.com/nico579/qtgmc-rs/releases/download/v0.4.1/qtgmc-linux-x86_64.tar.gz"
      sha256 "ad5fa484a532e43f16e814ecb8e6656e98bcd16a1a115c17e786d548bfc28e7d"
    end
  end

  def install
    bin.install "qtgmc"
    doc.install "README.md", "README.fr.md", "CREDITS.md", "THIRD-PARTY-LICENSES.txt"
  end

  test do
    system "ffmpeg", "-v", "error", "-f", "lavfi", "-i", "testsrc2=s=192x160:r=50:d=1", "-vf", "interlace=scan=tff",
           "-c:v", "ffv1", "interlaced.mkv"
    system bin/"qtgmc", "interlaced.mkv", "deinterlaced.mp4", "Preset=Draft"
    assert_path_exists testpath/"deinterlaced.mp4"
  end
end
