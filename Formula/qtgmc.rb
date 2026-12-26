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
      url "https://github.com/nico579/qtgmc-rs/releases/download/v0.3.1/qtgmc-macos-arm64.zip"
      sha256 "128cceb799db7a7d4163f86625472a3ef8a7d6bc090d9c269e501aac0c104a2e"
    end
    on_intel do
      url "https://github.com/nico579/qtgmc-rs/releases/download/v0.3.1/qtgmc-macos-x86_64.zip"
      sha256 "f607266db234a95a2092aaefe0d8c69ee76e1a7f64f5e67d67113e52391a6534"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nico579/qtgmc-rs/releases/download/v0.3.1/qtgmc-linux-arm64.tar.gz"
      sha256 "703ef8aff11f51b088c0adbd78a5f7111b62b071bfb4f5faee2a4205a6267279"
    end
    on_intel do
      url "https://github.com/nico579/qtgmc-rs/releases/download/v0.3.1/qtgmc-linux-x86_64.tar.gz"
      sha256 "8cd44666bfcaf15c1e30e0e8d89acaa5c28632d0b7eeed426e0f1f231d8d0bf4"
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
