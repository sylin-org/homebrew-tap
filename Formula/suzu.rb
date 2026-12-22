# Suzu — a tiny bell for your machines (sylin-org/suzu).
# Linux x86_64 and aarch64 release tarballs (macOS bottles planned).
# Users: brew install sylin-org/tap/suzu
class Suzu < Formula
  desc "Tiny, zero-config presence display service for USB displays and terminals"
  homepage "https://github.com/sylin-org/suzu"
  version "0.4.2"
  license "MIT"

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/sylin-org/suzu/releases/download/v#{version}/suzu-linux-x86_64.tar.gz"
      sha256 "ca4ebd14bba25a9d9dde8525464ce6760e39e5dbac0be90f9047f6904716e8c3"
    elsif Hardware::CPU.arm?
      url "https://github.com/sylin-org/suzu/releases/download/v#{version}/suzu-linux-aarch64.tar.gz"
      sha256 "59537c03c09bb16ab0547fc4a98dc71eef78ea2f1fe7bf3c086ec5bf76024fb0"
    end
  end

  def install
    bin.install "suzu"
  end

  def caveats
    <<~EOS
      The binary carries its own hardware manifests, embedded firmware,
      and web UI (/app/). To set up udev rules, serial permissions,
      SELinux labels, and the background service interactively:
        suzu install

      Quick commands:
        suzu doctor   # verify service, PATH, and USB permissions
        suzu launch   # open http://127.0.0.1:7899/app/
        suzu setup    # silicon-verify and flash a plugged-in USB display
        suzu pulse    # full-screen terminal presence display
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/suzu --version")
  end
end
