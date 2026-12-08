class Governor < Formula
  desc "Single-binary Rust shared-resource lease arbitrator, RW-lock queue, and fencing daemon"
  homepage "https://github.com/beckhq/governor"
  version "0.2.0"
  license "MIT"

  on_macos do
    url "https://github.com/beckhq/governor/releases/download/v0.2.0/governor-v0.2.0-universal-apple-darwin.tar.gz"
    sha256 "270286668698d1e5e218cca34e607800879a4b6931c4753eada498aba4efced9"
  end

  on_linux do
    on_intel do
      url "https://github.com/beckhq/governor/releases/download/v0.2.0/governor-v0.2.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "7a03429492e80e76ad608cd46592bf327aa3f884d767c9404fb96bf0fbf8e4b8"
    end

    on_arm do
      url "https://github.com/beckhq/governor/releases/download/v0.2.0/governor-v0.2.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "33ed3004d42ea5ad34fe0f4c3aaea5d773d7b32fadd67de6155ad114a4c942ba"
    end
  end

  def install
    bin.install "governor"
  end

  def caveats
    <<~EOS
      Install the bundled agent skill so Claude Code, Codex, Antigravity, or T3 Code can guide setup:
        governor skill install

      Run the 4-second local contention benchmark:
        governor bench --workers 6

      Or wrap any shared resource immediately with zero config:
        governor run -r local-pg -- cargo test --test integration
    EOS
  end

  test do
    assert_match "governor #{version}", shell_output("#{bin}/governor --version")
    assert_match "shared-resource", shell_output("#{bin}/governor --help")
  end
end
