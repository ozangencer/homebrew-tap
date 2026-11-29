class Pikap < Formula
  desc "Terminal remote for Spotify and YouTube Music: cover art, synced lyrics"
  homepage "https://github.com/ozangencer/pikap"
  url "https://github.com/ozangencer/pikap/releases/download/v0.2.5/pikap-v0.2.5-macos.tar.gz"
  version "0.2.5"
  sha256 "ce24c1f6c58b5f667d07c997d5131176d1643554ba807884f7d6dae6820b30f9"
  license "MIT"

  depends_on :macos

  def install
    bin.install "pikap"
  end

  def caveats
    <<~EOS
      Spotify: run `pikap auth spotify` once; it walks you through connecting
      your account.

      YouTube Music works signed out and plays through mpv:
        brew install mpv yt-dlp
        pikap --backend ytmusic
      To bring in your liked songs and playlists: `pikap auth ytmusic`

      `g S` switches between the two while pikap runs.
    EOS
  end

  test do
    assert_match "pikap #{version}", shell_output("#{bin}/pikap --version")
  end
end
