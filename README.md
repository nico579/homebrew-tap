# Homebrew tap

```
brew install nico579/tap/qtgmc
```

[qtgmc](https://github.com/nico579/qtgmc-rs) deinterlaces tapes, camcorder videos and DVDs: it is QTGMC, by Didée and -Vit-, as a single program. It needs ffmpeg, and Homebrew installs both. Then:

```
qtgmc video.mpg video-50p.mp4
```

`brew upgrade qtgmc` brings the new versions.

**On a Mac with an Intel chip**, Homebrew no longer has a ready-made ffmpeg, and would compile it, which takes very long. Take the [archive](https://github.com/nico579/qtgmc-rs/releases) instead, and put a ready-made [ffmpeg](https://ffmpeg.org/download.html) in the same folder.
