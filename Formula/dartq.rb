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
      url "https://github.com/fluttercandies/dartq/releases/download/v0.1.38/dartq-0.1.38-macos-arm64.tar.gz"
      sha256 "f3f4c6bb73e5d8c4fdc167f8f91e3e6517279b0c1c9e1c0a771f55d31e05a659"
    end
    on_intel do
      url "https://github.com/fluttercandies/dartq/releases/download/v0.1.38/dartq-0.1.38-macos-x86_64.tar.gz"
      sha256 "200b9d3a6b885f8d24cccab5e26d44fdb236fa78df8a52a65de3c4f33ecef736"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/fluttercandies/dartq/releases/download/v0.1.38/dartq-0.1.38-linux-arm64.tar.gz"
      sha256 "ca653e1738d5025de749e8396ab7e8c6e6adf27e46051a86a06b0ed90151b0bd"
    end
    on_intel do
      url "https://github.com/fluttercandies/dartq/releases/download/v0.1.38/dartq-0.1.38-linux-x86_64.tar.gz"
      sha256 "b113a5662a2ad8657336157902b7cdfd511ee63f07e1f8e4bf5a92d3ab392d25"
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
