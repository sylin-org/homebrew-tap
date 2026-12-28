# Suzu — a tiny bell for your machines (sylin-org/suzu).
# Linux x86_64 and aarch64 release tarballs (macOS bottles planned).
# Users: brew install sylin-org/tap/suzu
class Suzu < Formula
  desc "Tiny, zero-config presence display service for USB displays and terminals"
  homepage "https://github.com/sylin-org/suzu"
  version "0.6.0"
  license "MIT"

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/sylin-org/suzu/releases/download/v#{version}/suzu-linux-x86_64.tar.gz"
      sha256 "cdb09287a685713f442a13daf901ec37e5ae37f2b6de42a0a2bbd7069c4e1d8a"
    elsif Hardware::CPU.arm?
      url "https://github.com/sylin-org/suzu/releases/download/v#{version}/suzu-linux-aarch64.tar.gz"
      sha256 "ac3ad063989e027ff79dec2d438d3b2694ca1ddf6f607914d152364218a10ce5"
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
