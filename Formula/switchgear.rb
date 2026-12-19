class Switchgear < Formula
  desc "Single-binary Rust LLM traffic router, quota-pacing scheduler, and HA fleet console"
  homepage "https://github.com/beckhq/switchgear"
  version "0.2.4"
  license "MIT"

  on_macos do
    url "https://github.com/beckhq/switchgear/releases/download/v0.2.4/switchgear-v0.2.4-universal-apple-darwin.tar.gz"
    sha256 "a235e6db48a3c1d554837e8e1a50b18f336d164f8b76965ea658554c448df4f9"
  end

  on_linux do
    on_intel do
      url "https://github.com/beckhq/switchgear/releases/download/v0.2.4/switchgear-v0.2.4-x86_64-unknown-linux-musl.tar.gz"
      sha256 "ff4b231d85aff564bf8181e99d3b51e7fd5c88b085fd14a1c67066b8624d7565"
    end

    on_arm do
      url "https://github.com/beckhq/switchgear/releases/download/v0.2.4/switchgear-v0.2.4-aarch64-unknown-linux-musl.tar.gz"
      sha256 "2fbfc5c471a815da8cbf20c7b10ab6c5570390259945402f40d9ad8b94a21476"
    end
  end

  def install
    bin.install "switchgear"
  end

  def caveats
    <<~EOS
      Install the bundled agent skill so Claude Code, Codex, Antigravity, or T3 Code can guide setup:
        switchgear skill install

      Or try live telemetry in 30 seconds on loopback with zero stored credentials:
        switchgear hub --passthrough
        # Open http://127.0.0.1:8317

      Or initialize a full hub with an encrypted vault (zero sudo required):
        switchgear init --role hub
        switchgear service install --role hub
    EOS
  end

  test do
    assert_match "switchgear #{version}", shell_output("#{bin}/switchgear --version")
    assert_match "Single-binary Rust LLM account router", shell_output("#{bin}/switchgear --help")
  end
end
