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
      url "https://github.com/fluttercandies/dartq/releases/download/v0.1.35/dartq-0.1.35-macos-arm64.tar.gz"
      sha256 "938438fc1c30d51080f171e5d636960d4447bd1dd70c8d00923ad39fb6b091b1"
    end
    on_intel do
      url "https://github.com/fluttercandies/dartq/releases/download/v0.1.35/dartq-0.1.35-macos-x86_64.tar.gz"
      sha256 "6c518e1930f6865cd8f9846c7f36aff7b5acac357a9b4f00e2ff16ed23e404a8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/fluttercandies/dartq/releases/download/v0.1.35/dartq-0.1.35-linux-arm64.tar.gz"
      sha256 "1d0da556a7d24a59ba760a2e78f1fa131650b98862d4541d4db3768eba994c39"
    end
    on_intel do
      url "https://github.com/fluttercandies/dartq/releases/download/v0.1.35/dartq-0.1.35-linux-x86_64.tar.gz"
      sha256 "3897b84efb162bfdb809558270700c95c50e63843fb405bcf00cd603e1b5c4ec"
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
