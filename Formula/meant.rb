class Meant < Formula
  desc "Fix typos and write shell commands in plain English at your zsh prompt"
  homepage "https://meant.sh"
  url "https://github.com/meant-sh/meant/archive/refs/tags/v0.4.0.tar.gz"
  sha256 "4b74ac68669cd1e6065a611c0125cd76b0d1181aabeaccfa43bdb7739ba32083"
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

      To change how meant.sh works later, run:
        meant settings
    EOS
  end

  test do
    script = "source #{pkgshare}/lib/classify.zsh; _meant_classify 'gti status' off; print $reply"
    assert_equal "git status", shell_output("/bin/zsh -fc \"#{script.gsub("$", "\\$")}\"").strip
  end
end
