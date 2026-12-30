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
      url "https://github.com/nico579/qtgmc-rs/releases/download/v0.6.1/qtgmc-macos-arm64.zip"
      sha256 "9314176f355ff9852df5516ca21a597366a6147fc94cc60218e4957b1fc13f56"
    end
    on_intel do
      url "https://github.com/nico579/qtgmc-rs/releases/download/v0.6.1/qtgmc-macos-x86_64.zip"
      sha256 "a170d9cbdd85b66bb7b259791120983e30e444802e64ecd44ec7bd13ee28546c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nico579/qtgmc-rs/releases/download/v0.6.1/qtgmc-linux-arm64.tar.gz"
      sha256 "ab5dc9d4ab65e266fa5418a13d7a3ad693b1fe08a371f0d75418d81ca41ee306"
    end
    on_intel do
      url "https://github.com/nico579/qtgmc-rs/releases/download/v0.6.1/qtgmc-linux-x86_64.tar.gz"
      sha256 "fe64c45aa44d181d8bc02cacb133cb5ec1b833a058b6d83129775e03f4909473"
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
