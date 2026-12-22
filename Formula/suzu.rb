# Suzu — a tiny bell for your machines (sylin-org/suzu).
# Linux x86_64 and aarch64 release tarballs (macOS bottles planned).
# Users: brew install sylin-org/tap/suzu
class Suzu < Formula
  desc "Tiny, zero-config presence display service for USB displays and terminals"
  homepage "https://github.com/sylin-org/suzu"
  version "0.4.0"
  license "MIT"

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/sylin-org/suzu/releases/download/v#{version}/suzu-linux-x86_64.tar.gz"
      sha256 "2d53e93f9bd3a4b9c640b68c73977ea0490d3f801f904dd971869a6efe09a39c"
    elsif Hardware::CPU.arm?
      url "https://github.com/sylin-org/suzu/releases/download/v#{version}/suzu-linux-aarch64.tar.gz"
      sha256 "a00a4547a37f5da21a65df59e911df5da75d0a4ef92a6e12f3b2f26daca9ac23"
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
