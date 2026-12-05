# Generated from packaging/homebrew/fluid-speech-rs.rb in apiplant/fluid-speech-rs by the
# release workflow, which fills in the version and checksums and commits the
# result to apiplant/homebrew-tap as Formula/fluid-speech-rs.rb. Changes belong in
# the source repository: the next release overwrites this file.
class FluidSpeechRs < Formula
  desc "Fluid Speech Mini speech-to-text CLI and dictation daemon (candle)"
  homepage "https://github.com/apiplant/fluid-speech-rs"
  version "0.1.6"
  license "Apache-2.0"

  # No bottles: the release archives *are* the binaries, so the formula only
  # unpacks what the tagged workflow already built for each platform.
  on_macos do
    on_arm do
      url "https://github.com/apiplant/fluid-speech-rs/releases/download/v0.1.6/fluid-speech-rs-v0.1.6-aarch64-apple-darwin.tar.gz"
      sha256 "bd97e13dc272e4ac1802de85cd67317e93ee4797042f67ee1b5ff0fce8eab62d"
    end
  end
  on_linux do
    on_intel do
      url "https://github.com/apiplant/fluid-speech-rs/releases/download/v0.1.6/fluid-speech-rs-v0.1.6-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "0094dab871ee61d506a129a62b8e7fd073c31877485283f93e7e43233ecaafe4"
    end
    on_arm do
      url "https://github.com/apiplant/fluid-speech-rs/releases/download/v0.1.6/fluid-speech-rs-v0.1.6-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "f5b5b99c70d3628017d77ca37d16e514963f01427dfc0a55f77d923a89187000"
    end
  end

  conflicts_with "fluid-speech-rs-cuda", because: "both install the same binaries"

  def install
    bin.install "fluid-speech"
    bin.install "fluid-dictate"
    doc.install "README.md"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/fluid-speech --version")
  end
end
