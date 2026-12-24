# Written by the Charter release (cli/scripts/homebrew-formula.ts); edits here are replaced by the next release.
class CharterNightly < Formula
  desc "Command-line access to Charter workspaces (nightly channel)"
  homepage "https://charter.build"
  version "0.54.1"

  on_macos do
    on_arm do
      url "https://releases.charter.build/cli/nightly/0.54.1/charter-0.54.1-darwin-arm64.tar.gz"
      sha256 "82861a5f51ea4a28ab899e8037a35042bfc8606209991a97f51977da3bc5178d"
    end
    on_intel do
      # An Intel Homebrew on Apple silicon runs under Rosetta, which lacks the AVX the Intel build needs; the Apple
      # silicon binary runs natively there.
      if Hardware::CPU.in_rosetta2?
        url "https://releases.charter.build/cli/nightly/0.54.1/charter-0.54.1-darwin-arm64.tar.gz"
        sha256 "82861a5f51ea4a28ab899e8037a35042bfc8606209991a97f51977da3bc5178d"
      else
        url "https://releases.charter.build/cli/nightly/0.54.1/charter-0.54.1-darwin-x64.tar.gz"
        sha256 "c988da3c7c8d3693854921db2019a882007b07bc8f9be07ecacee43fe9b3db64"
      end
    end
  end

  on_linux do
    on_arm do
      url "https://releases.charter.build/cli/nightly/0.54.1/charter-0.54.1-linux-arm64.tar.gz"
      sha256 "0181f8b5822fab69b223f40b5c3e163a0a4f65c9ab0a60dbe73f1863f52d352f"
    end
    on_intel do
      url "https://releases.charter.build/cli/nightly/0.54.1/charter-0.54.1-linux-x64.tar.gz"
      sha256 "c152ccdd68d015ae78b3e779e54f44ad7c5851952bd9c4af2db352c368a1360d"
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
