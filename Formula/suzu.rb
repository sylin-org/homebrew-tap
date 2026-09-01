# Suzu — a tiny bell for your machines (sylin-org/suzu).
# Linux x86_64 only for now: Homebrew itself needs glibc, so the formula
# uses the gnu archive; the macOS tier is planned, not yet built, and
# Homebrew reports the formula as unsupported there until it ships.
# Users: brew install sylin-org/tap/suzu
class Suzu < Formula
  desc "A tiny bell for your machines — companion displays for software events"
  homepage "https://sylin.org/suzu/"
  version "0.1.0"
  license "MIT"

  depends_on arch: :x86_64

  on_linux do
    url "https://github.com/sylin-org/suzu/releases/download/v#{version}/suzu-v#{version}-x86_64-linux-gnu.tar.gz"
    sha256 "cc57d3d95fd23247f2145487d4e71eac9cc9ff0f05da950264c65d8871fce525"
  end

  def install
    bin.install "suzu"
  end

  def caveats
    <<~EOS
      The binary carries its own hardware manifests, firmware payloads,
      and workbench UI. Deploy the service (systemd or OpenRC):
        sudo suzu install
      then open the workbench: http://127.0.0.1:7899
      First steps: suzu scan · suzu prepare · suzu serve
    EOS
  end

  def test
    assert_match version.to_s, shell_output("#{bin}/suzu version")
  end
end
