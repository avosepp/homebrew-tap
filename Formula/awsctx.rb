class Awsctx < Formula
  desc "Switch AWS profiles in your current shell"
  homepage "https://github.com/avosepp/awsctx"
  url "https://github.com/avosepp/awsctx/archive/refs/tags/v1.0.0.tar.gz"
  sha256 "f8a775c2084d8956f8f487b8a90840ca18db44d40c44810f57ec10705da85bd1"
  license "MIT"

  depends_on "fzf"

  def install
    pkgshare.install "awsctx" => "awsctx.sh"
    zsh_completion.install "_awsctx"
    bash_completion.install "bash_completion.sh" => "awsctx"
    fish_function.install "fish/functions/awsctx.fish"
    fish_completion.install "fish/completions/awsctx.fish"
  end

  def caveats
    <<~EOS
      awsctx is a shell function, so your shell has to load it.
      For zsh or bash, add this to your ~/.zshrc or ~/.bashrc:
        source #{opt_pkgshare}/awsctx.sh

      Homebrew's fish loads it automatically.

      It also needs the AWS CLI. If you don't have it:
        brew install awscli
    EOS
  end

  test do
    output = shell_output("bash -c 'source #{pkgshare}/awsctx.sh && awsctx -' 2>&1", 2)
    assert_match "No previous context", output
  end
end
