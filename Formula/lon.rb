class Lon < Formula
  desc "Compact, canonical, lossless JSON codec for AI-first data exchange"
  homepage "https://github.com/fluttercandies/lon"
  url "https://github.com/fluttercandies/lon/releases/download/rust-v2.0.0/lon-2.0.0-aarch64-apple-darwin.tar.gz"
  license "BSD-3-Clause"

  livecheck do
    url "https://github.com/fluttercandies/lon/releases/latest"
    regex(/^rust-v?(\d+(?:\.\d+)+)$/i)
  end

  on_macos do
    on_arm do
      url "https://github.com/fluttercandies/lon/releases/download/rust-v2.0.0/lon-2.0.0-aarch64-apple-darwin.tar.gz"
      sha256 "feb9f99a6db6a659b32606f8384b8aaae7446a92a1a158770f16de9eb0d8dbff"
    end

    on_intel do
      url "https://github.com/fluttercandies/lon/releases/download/rust-v2.0.0/lon-2.0.0-x86_64-apple-darwin.tar.gz"
      sha256 "376d86138f884f41c4df7edd6f0d12d3073aacaa4a079d516a2fa6b431a5e91a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/fluttercandies/lon/releases/download/rust-v2.0.0/lon-2.0.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "f50f1789c03ceb43e9ed088fc1ca1d9fb83ff2fa5ee85d8ae2fc850f26b450e6"
    end

    on_intel do
      url "https://github.com/fluttercandies/lon/releases/download/rust-v2.0.0/lon-2.0.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "0be87cb74a62a5dc3897eec2b57e2ea6725ee40290f0fe7f8268002250a7986d"
    end
  end

  def install
    bin.install "lon"
  end

  test do
    assert_equal "{name:Ada active:true}",
      pipe_output("#{bin}/lon encode", '{"name":"Ada","active":true}').strip
  end
end
