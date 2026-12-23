# Written by the Charter release (cli/scripts/homebrew-formula.ts); edits here are replaced by the next release.
class CharterNightly < Formula
  desc "Command-line access to Charter workspaces (nightly channel)"
  homepage "https://charter.build"
  version "0.53.1"

  on_macos do
    on_arm do
      url "https://releases.charter.build/cli/nightly/0.53.1/charter-0.53.1-darwin-arm64.tar.gz"
      sha256 "1324d1d72d79e291728b5b5c3acde921c0a8eb8fd2da8828be0e577d7a047a04"
    end
    on_intel do
      # An Intel Homebrew on Apple silicon runs under Rosetta, which lacks the AVX the Intel build needs; the Apple
      # silicon binary runs natively there.
      if Hardware::CPU.in_rosetta2?
        url "https://releases.charter.build/cli/nightly/0.53.1/charter-0.53.1-darwin-arm64.tar.gz"
        sha256 "1324d1d72d79e291728b5b5c3acde921c0a8eb8fd2da8828be0e577d7a047a04"
      else
        url "https://releases.charter.build/cli/nightly/0.53.1/charter-0.53.1-darwin-x64.tar.gz"
        sha256 "1bce58c98c82061b270161be17bdf227af7db8817a05f1592060f4a68e770b7f"
      end
    end
  end

  on_linux do
    on_arm do
      url "https://releases.charter.build/cli/nightly/0.53.1/charter-0.53.1-linux-arm64.tar.gz"
      sha256 "ed3b298c5488b96e803f6c0c7cc1437d2c651ab9a2763bc71c3308bda5123dd1"
    end
    on_intel do
      url "https://releases.charter.build/cli/nightly/0.53.1/charter-0.53.1-linux-x64.tar.gz"
      sha256 "610f328d2699d824bf745d9cdb81b28379755203e1fe3996e76b8ec8ff8c7e5f"
    end
  end

  conflicts_with "charter-build/tap/charter", because: "every channel installs the charter command"

  def install
    bin.install "charter"
    (libexec/"channel").write "nightly\n"
  end

  test do
    system bin/"charter", "--version"
  end
end
