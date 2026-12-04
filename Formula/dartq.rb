# dartq Homebrew formula.
# Rendered by scripts/release/render-formula.sh from the v0.1.0 release
# assets, with three local corrections the tagged tree's template predates:
# the audit-compliant any_of dual license, no explicit version stanza, and
# the linux-arm64 block (the asset exists on the release). From v0.1.1 the
# in-repo template renders all of this directly.
class Dartq < Formula
  desc "Fast static analysis engine for Dart and Flutter"
  homepage "https://github.com/fluttercandies/dartq"
  license any_of: ["Apache-2.0", "MIT"]

  on_macos do
    on_arm do
      url "https://github.com/fluttercandies/dartq/releases/download/v0.1.31/dartq-0.1.31-macos-arm64.tar.gz"
      sha256 "b600accd2345877e8cb3ef1d5d18d22c596326b87453ee459ac2466452b7dd3e"
    end
    on_intel do
      url "https://github.com/fluttercandies/dartq/releases/download/v0.1.31/dartq-0.1.31-macos-x86_64.tar.gz"
      sha256 "326b3657deee1bffdf4c44189a3151cf3659b76416653cb01d5791afdc96bb30"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/fluttercandies/dartq/releases/download/v0.1.31/dartq-0.1.31-linux-arm64.tar.gz"
      sha256 "8ca4fda161447bd931e3da4af39bc75d5835245a19d9d73c6f2ab236b9761066"
    end
    on_intel do
      url "https://github.com/fluttercandies/dartq/releases/download/v0.1.31/dartq-0.1.31-linux-x86_64.tar.gz"
      sha256 "15d346d0815a6cfb6c1fe3a2d5083eed4a6cde4dc9b7c828e6a3fa637361cd9f"
    end
  end

  def install
    bin.install "dartq"
  end

  def caveats
    <<~EOS
      dartq analyzes Dart and Flutter code and needs a Dart SDK already on
      this machine (installed via Flutter, fvm, or dart.dev). It does not
      install or manage one: point it at your SDK with --sdk <dart-sdk-root>
      or the DART_SDK environment variable.
    EOS
  end

  test do
    system "#{bin}/dartq", "--version"
  end
end
