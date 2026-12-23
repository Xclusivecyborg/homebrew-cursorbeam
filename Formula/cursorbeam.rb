class Cursorbeam < Formula
  desc "Turn your iPhone into a wireless Mac trackpad"
  homepage "https://www.xclusivecyborg.xyz/cursorbeam"
  version "1.1.0"

  on_macos do
    url "https://github.com/Xclusivecyborg/cursorbeam-releases/releases/download/v1.1.0/cursorbeam-macos.zip"
    sha256 "e0c31f7d10db609755a6fab7c0cd02c324972c392e6beb7360f94b71943a8bf6"
  end

  def install
    bin.install "cursorbeam"
  end

  def caveats
    <<~EOS
      CursorBeam needs Accessibility access to control your cursor.

      On first launch it will prompt you automatically. If you missed it:
        System Settings → Privacy & Security → Accessibility
        → enable the toggle next to cursorbeam

      Your Mac's IP address is shown in the terminal when CursorBeam starts.
      Enter it in the CursorBeam iPhone app to connect.
    EOS
  end

  test do
    assert_predicate bin/"cursorbeam", :executable?
  end
end
