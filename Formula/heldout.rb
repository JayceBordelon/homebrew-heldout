class Heldout < Formula
  desc "Run Claude Code, Codex and Antigravity workers from the terminal"
  homepage "https://heldout.app"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/JayceBordelon/heldout/releases/download/v1.0.0/heldout-darwin-arm64.tar.gz"
      sha256 "5ff5bfd758ffd3320ab9ee704b1424f2b39bc36fa72d64307c75778c3aed9ccd"
    end
    on_intel do
      url "https://github.com/JayceBordelon/heldout/releases/download/v1.0.0/heldout-darwin-x64.tar.gz"
      sha256 "6e72b49e6f607da1acb415586957bc1f6840096a5f3a54c087a36b1b4a6cf189"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/JayceBordelon/heldout/releases/download/v1.0.0/heldout-linux-arm64.tar.gz"
      sha256 "bcfd1f4f75055f84ca6de07281aebbc58f78418925c030b05d36d4a7fe69216b"
    end
    on_intel do
      url "https://github.com/JayceBordelon/heldout/releases/download/v1.0.0/heldout-linux-x64.tar.gz"
      sha256 "88b96b2eb9fb1cd7f2acd5bb87559ea5e5b47c77e4caa9299d6eb184bc6837ea"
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
