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
      url "https://github.com/fluttercandies/dartq/releases/download/v0.1.34/dartq-0.1.34-macos-arm64.tar.gz"
      sha256 "fd2012fab6173d2bc17062d54a0c73b0ec36805faa4b03c49beb8151b7644f4c"
    end
    on_intel do
      url "https://github.com/fluttercandies/dartq/releases/download/v0.1.34/dartq-0.1.34-macos-x86_64.tar.gz"
      sha256 "be01b5a6a3e9e8e39583a97b517380ecfc51ee7b1f25dab43193c7615eb3c634"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/fluttercandies/dartq/releases/download/v0.1.34/dartq-0.1.34-linux-arm64.tar.gz"
      sha256 "a6b383a1cad6a9d182acc23e5658e78c39633a095748213a6dcf88cf26686e0a"
    end
    on_intel do
      url "https://github.com/fluttercandies/dartq/releases/download/v0.1.34/dartq-0.1.34-linux-x86_64.tar.gz"
      sha256 "85ea2a4deb411cee7e9b87b9a39d0418a4ec50a4a7550057eb3a9f804f189c0f"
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
