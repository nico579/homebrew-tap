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
      url "https://github.com/nico579/qtgmc-rs/releases/download/v0.6.2/qtgmc-macos-arm64.zip"
      sha256 "41be12ddda809ddb354e9d7708b594acd8a38df651f15c17c2871189aff5a119"
    end
    on_intel do
      url "https://github.com/nico579/qtgmc-rs/releases/download/v0.6.2/qtgmc-macos-x86_64.zip"
      sha256 "b1b3457dd62120249c0427e0658ec6cecf25ef54e45adfb29d002c5b7a6c9da2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nico579/qtgmc-rs/releases/download/v0.6.2/qtgmc-linux-arm64.tar.gz"
      sha256 "1955f14fb7c65f7781b9c5639c6c61d019f4b14c0355b54b4c14f69f4e7dd601"
    end
    on_intel do
      url "https://github.com/nico579/qtgmc-rs/releases/download/v0.6.2/qtgmc-linux-x86_64.tar.gz"
      sha256 "073dbe5bb2f5a868e91f3a2ce5d943e6932b4501450f0461784dd8fe13a76f25"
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
