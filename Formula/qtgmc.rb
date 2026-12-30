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
      url "https://github.com/nico579/qtgmc-rs/releases/download/v0.6.0/qtgmc-macos-arm64.zip"
      sha256 "e3524655bdc8861699550ba510eb4d97d9f799b72183099b53993d0e23194af6"
    end
    on_intel do
      url "https://github.com/nico579/qtgmc-rs/releases/download/v0.6.0/qtgmc-macos-x86_64.zip"
      sha256 "0c8eac1b7d03240903f9654ad11805241a03f2e52f143886d8540f702073fcaa"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nico579/qtgmc-rs/releases/download/v0.6.0/qtgmc-linux-arm64.tar.gz"
      sha256 "60753869a2671114cdfdd34d9bec59f3f569ab99d343c6a0e699e7ce831d0022"
    end
    on_intel do
      url "https://github.com/nico579/qtgmc-rs/releases/download/v0.6.0/qtgmc-linux-x86_64.tar.gz"
      sha256 "3fb5bde0f6837cb97762e120458159197fbbdf3d16c1d8c5686ffef8a5fc5dfe"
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
