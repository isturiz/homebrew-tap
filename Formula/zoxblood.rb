class Zoxblood < Formula
  desc "Smarter cd command: zoxide in Blood"
  homepage "https://github.com/isturiz/zoxblood"
  version "0.1.0"
  license "MIT"

  on_macos do
    depends_on macos: :sequoia

    on_arm do
      url "https://github.com/isturiz/zoxblood/releases/download/v0.1.0/zoxblood-aarch64-apple-darwin.tar.gz"
      sha256 "b2abbe51344cb8965977f191d81f2c43be16c2420242baa6280e003dcbfbfe3a"
    end
    on_intel do
      url "https://github.com/isturiz/zoxblood/releases/download/v0.1.0/zoxblood-x86_64-apple-darwin.tar.gz"
      sha256 "e32ae8f94989a33d8d6529744f2e51cd5b5da743bc0732124f4fab89f93b3b2d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/isturiz/zoxblood/releases/download/v0.1.0/zoxblood-aarch64-unknown-linux-musl.tar.gz"
      sha256 "b44b70f20f605cc81ce589eb869dc16999b8924446ca6277e09e641a8f5347c1"
    end
    on_intel do
      url "https://github.com/isturiz/zoxblood/releases/download/v0.1.0/zoxblood-x86_64-unknown-linux-musl.tar.gz"
      sha256 "1b19ab48413650e8506bdebffbf83527ddab295a880a3c99e0e2e6b5ee3fc638"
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
