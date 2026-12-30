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
      url "https://github.com/fluttercandies/dartq/releases/download/v0.1.41/dartq-0.1.41-macos-arm64.tar.gz"
      sha256 "c7e6ea1858be827b7a21c99163b4e85b0ec1f98da805d86812fcf2ef829dfca9"
    end
    on_intel do
      url "https://github.com/fluttercandies/dartq/releases/download/v0.1.41/dartq-0.1.41-macos-x86_64.tar.gz"
      sha256 "9132c1c906c9fc8d55bf416906e356a66c576075873b9c0c1baeb59d05511029"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/fluttercandies/dartq/releases/download/v0.1.41/dartq-0.1.41-linux-arm64.tar.gz"
      sha256 "816eb38da7b03c4f9585c697711b4199f6c12cd240730f73c53068ce71daafa7"
    end
    on_intel do
      url "https://github.com/fluttercandies/dartq/releases/download/v0.1.41/dartq-0.1.41-linux-x86_64.tar.gz"
      sha256 "4ddd9419110d8b9ce2aa13f4f82b998c286de3f7c3d29192f058c1f7dacbee64"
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
