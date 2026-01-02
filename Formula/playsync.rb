class Playsync < Formula
  desc "Command-line tool for syncing YouTube playlists"
  homepage "https://github.com/KilDesu/playsync"
  version "0.1.1-rc"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/KilDesu/playsync/releases/download/v0.1.1-rc/playsync-aarch64-apple-darwin.zip"
      sha256 "b2dad49b02dd814b1839519ea9fb9b1b40d9e5bec3f5ce1ac5d62b9b5bb75895"
    end

    on_intel do
      url "https://github.com/KilDesu/playsync/releases/download/v0.1.1-rc/playsync-x86_64-apple-darwin.zip"
      sha256 "0a9abfe2df13c69d55866cf0ce216454fb20ba8618d752dccab8c8163296710e"
    end
  end

  def install
    bin.install "playsync"
  end

  test do
    system "#{bin}/playsync", "--help"
  end
end
