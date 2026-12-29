class Awsctx < Formula
  desc "Switch AWS profiles in your current shell"
  homepage "https://github.com/avosepp/awsctx"
  url "https://github.com/avosepp/awsctx/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "32bb1e1ec21cb18ff5fb15c0e5c82a894f20d64dc388598240d245e340f10780"
  license "MIT"

  depends_on "fzf"

  def install
    pkgshare.install "awsctx" => "awsctx.sh"
    zsh_completion.install "_awsctx"
    bash_completion.install "bash_completion.sh" => "awsctx"
  end

  def caveats
    <<~EOS
      awsctx is a shell function, so your shell has to load it.
      Add this to your ~/.zshrc or ~/.bashrc:
        source #{opt_pkgshare}/awsctx.sh

      It also needs the AWS CLI. If you don't have it:
        brew install awscli
    EOS
  end

  test do
    output = shell_output("bash -c 'source #{pkgshare}/awsctx.sh && awsctx -' 2>&1", 2)
    assert_match "No previous context", output
  end
end
