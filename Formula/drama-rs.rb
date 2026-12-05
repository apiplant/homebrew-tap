# Generated from packaging/homebrew/drama-rs.rb in apiplant/drama-rs by the
# release workflow, which fills in the version and checksum and commits the
# result to apiplant/homebrew-tap as Formula/drama-rs.rb. Changes belong in
# the source repository: the next release overwrites this file.
class DramaRs < Formula
  desc "Fish Audio Drama 3 text-to-speech on CUDA or Apple Silicon (MLX)"
  homepage "https://github.com/apiplant/drama-rs"
  version "0.3.2"
  license "Apache-2.0"

  # The release archives are the binaries; no source build or bottles.
  on_macos do
    depends_on "ffmpeg"
    depends_on arch: :arm64
    depends_on macos: :sequoia
    on_arm do
      url "https://github.com/apiplant/drama-rs/releases/download/v0.3.2/drama-rs-v0.3.2-aarch64-apple-darwin.tar.gz"
      sha256 "00f2328b06879f4d6e33eadde8bf6b22a41b191dabc12f8e47b1a9f29c33e069"
    end
  end
  on_linux do
    depends_on arch: :x86_64
    on_intel do
      url "https://github.com/apiplant/drama-rs/releases/download/v0.3.2/drama-rs-v0.3.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "43cb06e85f654997bd5b4818a15d5701534dfa3c6f00876d42dc2bf6ae30a945"
    end
  end

  def install
    bin.install "drama"
    (share/"drama-rs").install "mlx.metallib" if OS.mac?
    doc.install "README.md"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/drama --version")
  end
end
