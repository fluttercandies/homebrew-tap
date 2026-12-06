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
      url "https://github.com/fluttercandies/dartq/releases/download/v0.1.33/dartq-0.1.33-macos-arm64.tar.gz"
      sha256 "9d3524b9e476b74d76b13ac12995fc7cf0ba3936cc0f735456fb84e8090f4773"
    end
    on_intel do
      url "https://github.com/fluttercandies/dartq/releases/download/v0.1.33/dartq-0.1.33-macos-x86_64.tar.gz"
      sha256 "354f0ae191b40db0385dd32bab1f99135e6ea91f27c8670498b79126ed1a976e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/fluttercandies/dartq/releases/download/v0.1.33/dartq-0.1.33-linux-arm64.tar.gz"
      sha256 "160fa98b4360464c6375728a2f6018fa19d904cfb07ca4ea70b3a99e3a2c4981"
    end
    on_intel do
      url "https://github.com/fluttercandies/dartq/releases/download/v0.1.33/dartq-0.1.33-linux-x86_64.tar.gz"
      sha256 "0b255d5902b01c7023a3ae85d1a5a18247e4494d82f082b384225eff268b203c"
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
