class Cursorbeam < Formula
  desc "Turn your iPhone into a wireless Mac trackpad"
  homepage "https://www.xclusivecyborg.xyz/cursorbeam"
  version "1.1.0"

  on_macos do
    url "https://github.com/Xclusivecyborg/cursorbeam-releases/releases/download/v1.1.0/cursorbeam-macos.zip"
    sha256 "4b99680139a2e6894563cebdfec0dd075486168f7f5cb47726f2ffa1c768838c"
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
