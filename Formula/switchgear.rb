class Switchgear < Formula
  desc "Single-binary Rust LLM traffic router, quota-pacing scheduler, and HA fleet console"
  homepage "https://github.com/beckhq/switchgear"
  version "0.2.1"
  license "MIT"

  on_macos do
    url "https://github.com/beckhq/switchgear/releases/download/v0.2.1/switchgear-v0.2.1-universal-apple-darwin.tar.gz"
    sha256 "1395c7af837076d57f9bd6cb004ff7287199e68212e19f520535942498b96726"
  end

  on_linux do
    on_intel do
      url "https://github.com/beckhq/switchgear/releases/download/v0.2.1/switchgear-v0.2.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "430840ec59f51f154526589d1e41536f2ed2121ae6e33327fbc260de571ce14"
    end

    on_arm do
      url "https://github.com/beckhq/switchgear/releases/download/v0.2.1/switchgear-v0.2.1-aarch64-unknown-linux-musl.tar.gz"
      sha256 "6a0a60f45932ef123561c97aa9771b8d127e273373306813d9f348f3c9a17586"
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
