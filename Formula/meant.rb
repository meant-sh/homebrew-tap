class Meant < Formula
  desc "Fix typos and write shell commands in plain English at your zsh prompt"
  homepage "https://meant.sh"
  url "https://github.com/meant-sh/meant/archive/refs/tags/v0.13.0.tar.gz"
  sha256 "ac9d38ca8b1cf5715546c9a669df9ecd8fa422b829d2d9b63ad09c803a3e43b0"
  license "MIT"

  # llama.cpp runs the model trained for meant.sh, which `meant setup` offers.
  # meant.sh works without it, so --without-llama.cpp leaves it out.
  depends_on "llama.cpp" => :recommended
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

      The first new terminal offers to set up a model trained for meant.sh.
      To see that offer again, or to remove the model, run:
        meant setup

      To change how meant.sh works later, run:
        meant settings
    EOS
  end

  test do
    script = "source #{pkgshare}/lib/classify.zsh; _meant_classify 'gti status' off; print $reply"
    assert_equal "git status", shell_output("/bin/zsh -fc \"#{script.gsub("$", "\\$")}\"").strip
  end
end
