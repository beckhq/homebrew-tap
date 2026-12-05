class Switchgear < Formula
  desc "Single-binary Rust LLM traffic router, quota-pacing scheduler, and HA fleet console"
  homepage "https://github.com/beckhq/switchgear"
  version "0.2.2"
  license "MIT"

  on_macos do
    url "https://github.com/beckhq/switchgear/releases/download/v0.2.2/switchgear-v0.2.2-universal-apple-darwin.tar.gz"
    sha256 "ac770720ea14b10d4cf2c1d6c75f1db74efed7aa25733de67b59f1a3301dc0cd"
  end

  on_linux do
    on_intel do
      url "https://github.com/beckhq/switchgear/releases/download/v0.2.2/switchgear-v0.2.2-x86_64-unknown-linux-musl.tar.gz"
      sha256 "0afebdb03fcd8d10b72d290faabf96ce47cfcb5660e605e52c8bff25f31efc13"
    end

    on_arm do
      url "https://github.com/beckhq/switchgear/releases/download/v0.2.2/switchgear-v0.2.2-aarch64-unknown-linux-musl.tar.gz"
      sha256 "1b34a7097b9c27d880d8318a6bd11ca376a08c9af9389e773bd6b90ad7d3d4da"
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
