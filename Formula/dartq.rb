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
      url "https://github.com/fluttercandies/dartq/releases/download/v0.1.40/dartq-0.1.40-macos-arm64.tar.gz"
      sha256 "2af81b177668a8b289ba2704cf71dbfab9dea71e2cb4489b77600ae1c6b208e9"
    end
    on_intel do
      url "https://github.com/fluttercandies/dartq/releases/download/v0.1.40/dartq-0.1.40-macos-x86_64.tar.gz"
      sha256 "b0d41b6468dfe0d65240b625b72dc089a5fd55cfff5aef7c58ccc5c4d9d86b70"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/fluttercandies/dartq/releases/download/v0.1.40/dartq-0.1.40-linux-arm64.tar.gz"
      sha256 "8e23fd31cf2163d17d48ada507db4fe67b271bb2acdf417462c1a059394c2f91"
    end
    on_intel do
      url "https://github.com/fluttercandies/dartq/releases/download/v0.1.40/dartq-0.1.40-linux-x86_64.tar.gz"
      sha256 "cb4633b61205f95fb730227fd7afb41dcdc2db0f7203ac65477699181e5db4ad"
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
