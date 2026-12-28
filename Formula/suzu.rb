# Suzu — a tiny bell for your machines (sylin-org/suzu).
# Linux x86_64 and aarch64 release tarballs (macOS bottles planned).
# Users: brew install sylin-org/tap/suzu
class Suzu < Formula
  desc "Tiny, zero-config presence display service for USB displays and terminals"
  homepage "https://github.com/sylin-org/suzu"
  version "0.6.1"
  license "MIT"

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/sylin-org/suzu/releases/download/v#{version}/suzu-linux-x86_64.tar.gz"
      sha256 "69250a60143c83cbd198fc36fe3d656f83448df3d6772fd027c425309e57c328"
    elsif Hardware::CPU.arm?
      url "https://github.com/sylin-org/suzu/releases/download/v#{version}/suzu-linux-aarch64.tar.gz"
      sha256 "6268b65b2482ba3909bc709ed4a1e4ce08f7d4ce55233919d562a7fe34015f0e"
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
