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
      url "https://github.com/nico579/qtgmc-rs/releases/download/v0.5.0/qtgmc-macos-arm64.zip"
      sha256 "649d1a65b5d54a67583c30bd6976cab2efecf335d21c280b7f1366acb3de017e"
    end
    on_intel do
      url "https://github.com/nico579/qtgmc-rs/releases/download/v0.5.0/qtgmc-macos-x86_64.zip"
      sha256 "7fe6508648910cca19d3df977d4b36f6541900ab597e9f322a8914583b3dae8d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nico579/qtgmc-rs/releases/download/v0.5.0/qtgmc-linux-arm64.tar.gz"
      sha256 "4c6a23ea1726ff28f184dddaee0389a286ae478b58bac611e655f9265f9fcbe1"
    end
    on_intel do
      url "https://github.com/nico579/qtgmc-rs/releases/download/v0.5.0/qtgmc-linux-x86_64.tar.gz"
      sha256 "8a9799758609dd7e83282a42430b0b9b07d4fe4ca507162d7c1029c43468ac38"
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
