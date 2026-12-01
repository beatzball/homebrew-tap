class Preen < Formula
  desc "Browse Markdown and diffs in the terminal"
  homepage "https://github.com/beatzball/preen"
  url "https://github.com/beatzball/preen/archive/refs/tags/v0.8.0.tar.gz"
  sha256 "5ca7998b38e139d54253665dfba4ecc3bf66818536fe2851061ad7db07def6c1"
  license "MIT"

  depends_on "fzf"
  depends_on "git-delta"
  depends_on "glow"

  def install
    # The script resolves symlinks and reads VERSION from its parent directory.
    libexec.install "VERSION"
    (libexec/"bin").install "bin/preen"
    bin.install_symlink libexec/"bin/preen"
    pkgshare.install "themes/glow-roost.json"
  end

  test do
    assert_equal "preen #{version}", shell_output("#{bin}/preen --version").strip
  end
end
