class Switchgear < Formula
  desc "Single-binary Rust LLM traffic router, quota-pacing scheduler, and HA fleet console"
  homepage "https://github.com/beckhq/switchgear"
  version "0.2.3"
  license "MIT"

  on_macos do
    url "https://github.com/beckhq/switchgear/releases/download/v0.2.3/switchgear-v0.2.3-universal-apple-darwin.tar.gz"
    sha256 "257bccb43715d628ca04d9908ce17f6379f68337507b5df582f9b6ac073a4d21"
  end

  on_linux do
    on_intel do
      url "https://github.com/beckhq/switchgear/releases/download/v0.2.3/switchgear-v0.2.3-x86_64-unknown-linux-musl.tar.gz"
      sha256 "aebc553f1a585db3a57ac344d0179ccd17a9bceab89de53f926e2b9493f476bf"
    end

    on_arm do
      url "https://github.com/beckhq/switchgear/releases/download/v0.2.3/switchgear-v0.2.3-aarch64-unknown-linux-musl.tar.gz"
      sha256 "3f2a0ce4f3cb9552bd19dd0c2f9863c9868da6669d7f05f787234288213aa42b"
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
