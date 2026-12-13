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
      url "https://github.com/fluttercandies/dartq/releases/download/v0.1.36/dartq-0.1.36-macos-arm64.tar.gz"
      sha256 "b200a165766375eeaea1d79b8b02a6040049356d5e5fb609bff643c0bc97dd8b"
    end
    on_intel do
      url "https://github.com/fluttercandies/dartq/releases/download/v0.1.36/dartq-0.1.36-macos-x86_64.tar.gz"
      sha256 "116fcc2b0adb1a7ab5766c075db0b98e7d5e8ee921aa6110b2e0d200b79fe5f8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/fluttercandies/dartq/releases/download/v0.1.36/dartq-0.1.36-linux-arm64.tar.gz"
      sha256 "30b2daf78c0c9f3b51251b86cb263499545f3ae23c6127d83775208b6c6e754c"
    end
    on_intel do
      url "https://github.com/fluttercandies/dartq/releases/download/v0.1.36/dartq-0.1.36-linux-x86_64.tar.gz"
      sha256 "778f8c33d04e8bde65e066fe9f3a8e1d1bdeb2a00941f4cd32fcb7a9cee77dca"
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
