# Written by the Charter release (cli/scripts/homebrew-formula.ts); edits here are replaced by the next release.
class CharterNightly < Formula
  desc "Command-line access to Charter workspaces (nightly channel)"
  homepage "https://charter.build"
  version "0.50.1"

  on_macos do
    on_arm do
      url "https://releases.charter.build/cli/nightly/0.50.1/charter-0.50.1-darwin-arm64.tar.gz"
      sha256 "04fb2693b4129eeae89770175d6306a5cb57fd25eaa69a3691cce70ff3b8fb95"
    end
    on_intel do
      # An Intel Homebrew on Apple silicon runs under Rosetta, which lacks the AVX the Intel build needs; the Apple
      # silicon binary runs natively there.
      if Hardware::CPU.in_rosetta2?
        url "https://releases.charter.build/cli/nightly/0.50.1/charter-0.50.1-darwin-arm64.tar.gz"
        sha256 "04fb2693b4129eeae89770175d6306a5cb57fd25eaa69a3691cce70ff3b8fb95"
      else
        url "https://releases.charter.build/cli/nightly/0.50.1/charter-0.50.1-darwin-x64.tar.gz"
        sha256 "d66ad76550c3dbb320a90a8d2302741527ec5a3b199ac287af29086afcf6b6ed"
      end
    end
  end

  on_linux do
    on_arm do
      url "https://releases.charter.build/cli/nightly/0.50.1/charter-0.50.1-linux-arm64.tar.gz"
      sha256 "07e76b55c1ed4315795f16970fcfd8a3cf2aaf42715582e260bf1e43cd173328"
    end
    on_intel do
      url "https://releases.charter.build/cli/nightly/0.50.1/charter-0.50.1-linux-x64.tar.gz"
      sha256 "904645f68ec019f81ed0c35114ef1f2ef9330a4ab599c4f241d48220939b511b"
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
