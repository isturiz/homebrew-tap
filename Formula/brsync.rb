class Brsync < Formula
  desc "File copying over rsync's own protocol: rsync in Blood"
  homepage "https://github.com/isturiz/brsync"
  license "MIT"

  on_macos do
    depends_on macos: :sequoia

    on_arm do
      url "https://github.com/isturiz/brsync/releases/download/v0.1.0/brsync-aarch64-apple-darwin.tar.gz"
      sha256 "4e11e38e44b92eaa62e07c408969b0b70a25310d3dd3c4c76de33a0c177b2309"
    end
    on_intel do
      url "https://github.com/isturiz/brsync/releases/download/v0.1.0/brsync-x86_64-apple-darwin.tar.gz"
      sha256 "a8c26f62c3a65386e4c5a47e28ce8a39bde02589d39ca1e4a64cc1626b1defaf"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/isturiz/brsync/releases/download/v0.1.0/brsync-aarch64-unknown-linux-musl.tar.gz"
      sha256 "d49fbcc38f14b6e92f9050e158c9b2582b8ccea9db566231153e54c5ef7faf31"
    end
    on_intel do
      url "https://github.com/isturiz/brsync/releases/download/v0.1.0/brsync-x86_64-unknown-linux-musl.tar.gz"
      sha256 "5705ccf73b762f0007322ba4e1f52a0b148466e09138f4598e0752b697c2c4b9"
    end
  end

  deny_network_access!

  def install
    bin.install "brsync"
  end

  test do
    assert_match "version #{version} ", shell_output("#{bin}/brsync --version")
    (testpath/"new/sub").mkpath
    (testpath/"new/sub/file").write "one"
    (testpath/"old").mkpath
    (testpath/"old/gone").write "two"
    system bin/"brsync", "-a", "--delete", "new/", "old/"
    assert_equal "one", (testpath/"old/sub/file").read
    refute_path_exists testpath/"old/gone"
  end
end
