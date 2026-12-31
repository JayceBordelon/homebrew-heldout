class Heldout < Formula
  desc "Run Claude Code, Codex and Antigravity workers from the terminal"
  homepage "https://heldout.app"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/JayceBordelon/heldout/releases/download/v1.1.0/heldout-darwin-arm64.tar.gz"
      sha256 "ec40d83995ed5f8a630c59fdd79be367f119c68940412707ccba3f1a967a416d"
    end
    on_intel do
      url "https://github.com/JayceBordelon/heldout/releases/download/v1.1.0/heldout-darwin-x64.tar.gz"
      sha256 "f023e24eb3275347f7194b146a2fa9851c97841c76eb8bc3e641f486403c380f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/JayceBordelon/heldout/releases/download/v1.1.0/heldout-linux-arm64.tar.gz"
      sha256 "40160aacaeee19f6bc71ab5823264dbf0329c1f22e527ee9613a4bff5c0ae386"
    end
    on_intel do
      url "https://github.com/JayceBordelon/heldout/releases/download/v1.1.0/heldout-linux-x64.tar.gz"
      sha256 "46155f1b4834fcf66736d09288a7bad20db5630082352d7380599372e625816d"
    end
  end

  # The tarball holds only bin/, and Homebrew unpacks into a lone top folder, so heldout is at the top here.
  def install
    bin.install "heldout"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/heldout --version").strip
  end
end
