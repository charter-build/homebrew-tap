# Written by the Charter release (cli/scripts/homebrew-formula.ts); edits here are replaced by the next release.
class CharterNightly < Formula
  desc "Command-line access to Charter workspaces (nightly channel)"
  homepage "https://charter.build"
  version "0.55.2"

  on_macos do
    on_arm do
      url "https://releases.charter.build/cli/nightly/0.55.2/charter-0.55.2-darwin-arm64.tar.gz"
      sha256 "6a66a3cfdf03d91b4866d0474040fcea6c4633a74328a49532603b724c25c6c3"
    end
    on_intel do
      # An Intel Homebrew on Apple silicon runs under Rosetta, which lacks the AVX the Intel build needs; the Apple
      # silicon binary runs natively there.
      if Hardware::CPU.in_rosetta2?
        url "https://releases.charter.build/cli/nightly/0.55.2/charter-0.55.2-darwin-arm64.tar.gz"
        sha256 "6a66a3cfdf03d91b4866d0474040fcea6c4633a74328a49532603b724c25c6c3"
      else
        url "https://releases.charter.build/cli/nightly/0.55.2/charter-0.55.2-darwin-x64.tar.gz"
        sha256 "af65cabed0f62ce9f3ab2f4b91230f4975d685bdf2495dc3beacfe1c5e5f1586"
      end
    end
  end

  on_linux do
    on_arm do
      url "https://releases.charter.build/cli/nightly/0.55.2/charter-0.55.2-linux-arm64.tar.gz"
      sha256 "0e6fa879e4fdc279add478bb681c20a3ded3d1cd96e2d71de3977598eb74110b"
    end
    on_intel do
      url "https://releases.charter.build/cli/nightly/0.55.2/charter-0.55.2-linux-x64.tar.gz"
      sha256 "307a82ba635dd28fbe26b131fd299a834adeed16df53255023eb0190c121debf"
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
