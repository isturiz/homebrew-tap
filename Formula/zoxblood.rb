class Zoxblood < Formula
  desc "Smarter cd command: zoxide in Blood"
  homepage "https://github.com/isturiz/zoxblood"
  license "MIT"

  on_macos do
    depends_on macos: :sequoia

    on_arm do
      url "https://github.com/isturiz/zoxblood/releases/download/v0.1.1/zoxblood-aarch64-apple-darwin.tar.gz"
      sha256 "71d9e0bb10f1770e087fac9bb76c8efb33eaa2755290cd5d3db72d6c9e0d8193"
    end
    on_intel do
      url "https://github.com/isturiz/zoxblood/releases/download/v0.1.1/zoxblood-x86_64-apple-darwin.tar.gz"
      sha256 "ef88d8c6a3c4cead1a34a39156a41896c668ec4a6235b7abfcf132b42b19738b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/isturiz/zoxblood/releases/download/v0.1.1/zoxblood-aarch64-unknown-linux-musl.tar.gz"
      sha256 "bd8b8adcb774a18480e4e4bc43963aab70ffc4f3ad490de65554a0abab5c44fe"
    end
    on_intel do
      url "https://github.com/isturiz/zoxblood/releases/download/v0.1.1/zoxblood-x86_64-unknown-linux-musl.tar.gz"
      sha256 "c9bdc1af6a30f5bae0fac93e22b6e9770be3bf640eddd5d0791324e64915fcea"
    end
  end

  deny_network_access!

  def install
    bin.install "zoxblood"
    bash_completion.install "completions/zoxblood.bash" => "zoxblood"
    zsh_completion.install "completions/_zoxblood"
    fish_completion.install "completions/zoxblood.fish"
    pwsh_completion.install "completions/_zoxblood.ps1"
    share.install "man"
  end

  def caveats
    <<~EOS
      Add zoxblood to the configuration of your shell:
        https://github.com/isturiz/zoxblood#set-up
      `zi` needs fzf.
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/zoxblood --version")
    assert_empty shell_output("#{bin}/zoxblood add /").strip
    assert_equal "/", shell_output("#{bin}/zoxblood query").strip
  end
end
