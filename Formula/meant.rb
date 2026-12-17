class Meant < Formula
  desc "Fix typos and write shell commands in plain English at your zsh prompt"
  homepage "https://meant.sh"
  url "https://github.com/meant-sh/meant/archive/refs/tags/v0.1.2.tar.gz"
  sha256 "a088ed638608fcd0f79c70592b1f65f7e136aafcd7ac0a0130f4cb06a2cc3c0e"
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
