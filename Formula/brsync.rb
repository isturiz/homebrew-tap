class Brsync < Formula
  desc "File copying over rsync's own protocol: rsync in Blood"
  homepage "https://github.com/isturiz/brsync"
  license "MIT"

  on_macos do
    depends_on macos: :sequoia

    on_arm do
      url "https://github.com/isturiz/brsync/releases/download/v0.1.1/brsync-aarch64-apple-darwin.tar.gz"
      sha256 "3b358dcfa5d7bf1537fdaef0f913468de7b328baafd519ac00dae6a24a9b0120"
    end
    on_intel do
      url "https://github.com/isturiz/brsync/releases/download/v0.1.1/brsync-x86_64-apple-darwin.tar.gz"
      sha256 "282b9908770daa2e47e41e35c9e21c3d5415db1eb1aea2b11510f74c98ac0bf3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/isturiz/brsync/releases/download/v0.1.1/brsync-aarch64-unknown-linux-musl.tar.gz"
      sha256 "2079b46b94e0088195affc08e9e40c2be68d5b3bfc450f0ad71f7cd004a6bfcb"
    end
    on_intel do
      url "https://github.com/isturiz/brsync/releases/download/v0.1.1/brsync-x86_64-unknown-linux-musl.tar.gz"
      sha256 "dd6cebca059008c8d61ee4d1c51acbd868b7a9d448e84cc4b23869d08b246363"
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
