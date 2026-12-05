class Switchgear < Formula
  desc "Single-binary Rust LLM traffic router, quota-pacing scheduler, and HA fleet console"
  homepage "https://github.com/beckhq/switchgear"
  version "0.2.0"
  license "MIT"

  on_macos do
    url "https://github.com/beckhq/switchgear/releases/download/v0.2.0/switchgear-v0.2.0-universal-apple-darwin.tar.gz"
    sha256 "30b5789e71c4d79ca87ae54f8ba0cba2c23bb648cafd1e816f44e4d022541918"
  end

  on_linux do
    on_intel do
      url "https://github.com/beckhq/switchgear/releases/download/v0.2.0/switchgear-v0.2.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "60cd581f2b65251e9ec410ea8cc741b35a83d2fef84a4cb9ed7db8e94af4449e"
    end

    on_arm do
      url "https://github.com/beckhq/switchgear/releases/download/v0.2.0/switchgear-v0.2.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "efa28a72aaeb16b344d17d6416206c62d1ba6f1db845912eac1a51492d81f8d6"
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
