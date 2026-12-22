# Written by the Charter release (cli/scripts/homebrew-formula.ts); edits here are replaced by the next release.
class CharterNightly < Formula
  desc "Command-line access to Charter workspaces (nightly channel)"
  homepage "https://charter.build"
  version "0.51.1"

  on_macos do
    on_arm do
      url "https://releases.charter.build/cli/nightly/0.51.1/charter-0.51.1-darwin-arm64.tar.gz"
      sha256 "d27e2f4e7b193736fd6701bb710eb2710b0ea21ec689e4c57f6adfb609ecafd9"
    end
    on_intel do
      # An Intel Homebrew on Apple silicon runs under Rosetta, which lacks the AVX the Intel build needs; the Apple
      # silicon binary runs natively there.
      if Hardware::CPU.in_rosetta2?
        url "https://releases.charter.build/cli/nightly/0.51.1/charter-0.51.1-darwin-arm64.tar.gz"
        sha256 "d27e2f4e7b193736fd6701bb710eb2710b0ea21ec689e4c57f6adfb609ecafd9"
      else
        url "https://releases.charter.build/cli/nightly/0.51.1/charter-0.51.1-darwin-x64.tar.gz"
        sha256 "5906dce04fb3fda0223f1f040071674901b9aecc90c309c49f76defe991372f6"
      end
    end
  end

  on_linux do
    on_arm do
      url "https://releases.charter.build/cli/nightly/0.51.1/charter-0.51.1-linux-arm64.tar.gz"
      sha256 "ef7d08e8e564e001688c4c7ca1206ecb43b806ed1e943b2ad01470af791f5868"
    end
    on_intel do
      url "https://releases.charter.build/cli/nightly/0.51.1/charter-0.51.1-linux-x64.tar.gz"
      sha256 "3f938332fac6296d480bc92052f1d71f0b2a8e360084d84e3253eafb1da522dd"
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
