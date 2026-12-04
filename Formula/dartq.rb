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
      sha256 "dffbf2a68185484906b82285df4e5d048d075a84cc038d49b1f946144b970bb7"
    end
    on_intel do
      url "https://github.com/fluttercandies/dartq/releases/download/v0.1.32/dartq-0.1.32-macos-x86_64.tar.gz"
      sha256 "b9b9f6ec543c28b8a20e2704ab74e5728b9af95c6848ec7ffa355520ff119568"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/fluttercandies/dartq/releases/download/v0.1.32/dartq-0.1.32-linux-arm64.tar.gz"
      sha256 "66406b46a4d59859c7c2c6890e0789e161a73cdb59df01e4f918823cf202c3bb"
    end
    on_intel do
      url "https://github.com/fluttercandies/dartq/releases/download/v0.1.32/dartq-0.1.32-linux-x86_64.tar.gz"
      sha256 "dda43e7ca42e8590b95ef2cfb1e5647e72aabcbae8b0b38d7a77f947c63f14e0"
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
