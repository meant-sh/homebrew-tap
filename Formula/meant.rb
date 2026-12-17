class Meant < Formula
  desc "Fix typos and write shell commands in plain English at your zsh prompt"
  homepage "https://meant.sh"
  url "https://github.com/meant-sh/meant/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "87a0cda0e889060eb2a3b9dc37ea14f19cad20172555167420d1a10ce731022d"
  license "MIT"

  # The fm command that writes the commands comes with macOS 27.
  depends_on macos: :golden_gate

  def install
    pkgshare.install "meant.plugin.zsh", "lib"
  end

  def caveats
    <<~EOS
      To finish, add this line to the end of your ~/.zshrc:
        source #{opt_pkgshare}/meant.plugin.zsh

      Then accept Apple's terms for the model and open a new terminal:
        sudo fm license
    EOS
  end

  test do
    script = "source #{pkgshare}/lib/classify.zsh; _meant_classify 'gti status' off; print $reply"
    assert_equal "git status", shell_output("/bin/zsh -fc \"#{script.gsub("$", "\\$")}\"").strip
  end
end
