# Suzu — a tiny bell for your machines (sylin-org/suzu).
# Linux x86_64 and aarch64 release tarballs (macOS bottles planned).
# Users: brew install sylin-org/tap/suzu
class Suzu < Formula
  desc "Tiny, zero-config presence display service for USB displays and terminals"
  homepage "https://github.com/sylin-org/suzu"
  version "0.3.2"
  license "MIT"

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/sylin-org/suzu/releases/download/v#{version}/suzu-linux-x86_64.tar.gz"
      sha256 "4de57ea81d73597a3c1815831a6a977f008bf3e2cd2ab8b2650a4ce2b38bc1e4"
    elsif Hardware::CPU.arm?
      url "https://github.com/sylin-org/suzu/releases/download/v#{version}/suzu-linux-aarch64.tar.gz"
      sha256 "648fc05c96b5a016bd9e2f4af8772f14a9873c6ee00f1f8dc3e76d8c2a9ad22c"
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
