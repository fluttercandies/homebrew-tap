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
      url "https://github.com/fluttercandies/dartq/releases/download/v0.1.32/dartq-0.1.32-macos-arm64.tar.gz"
      sha256 "7c4247f6d90e0a7d44cfd5abc941e23e826ee5c3967a042070055370bdae7b1b"
    end
    on_intel do
      url "https://github.com/fluttercandies/dartq/releases/download/v0.1.32/dartq-0.1.32-macos-x86_64.tar.gz"
      sha256 "dea7ab611dba31adc563676beac6d492798f4a007a8e7375acc351dca36cb8f2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/fluttercandies/dartq/releases/download/v0.1.32/dartq-0.1.32-linux-arm64.tar.gz"
      sha256 "002e0b55024920a40bb6c5d5b8cfc35b2244ab61704079c6581fed2270a897cf"
    end
    on_intel do
      url "https://github.com/fluttercandies/dartq/releases/download/v0.1.32/dartq-0.1.32-linux-x86_64.tar.gz"
      sha256 "de51e3e9a48c82623af052ed23495635ec124f34c875804b9f609edd5dfbd720"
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
