class Rustmaninoff < Formula
  desc "Checkov-compatible IaC scanner in a single Rust binary"
  homepage "https://github.com/jose-compu/rustmaninoff"
  version "0.6.11"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/jose-compu/rustmaninoff/releases/download/v0.6.11/rustmaninoff-aarch64-apple-darwin.tar.gz"
      sha256 "90406c68ff0d84d324ccd2707c9b25f7b87789be2b0a2a5b6ca834afeeb4eeba"
    end
    on_intel do
      url "https://github.com/jose-compu/rustmaninoff/releases/download/v0.6.11/rustmaninoff-x86_64-apple-darwin.tar.gz"
      sha256 "ada805eba50d5cd3aa92d108f7e6068e42933f2dc3fe9a417c7f45c5fd4de339"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/jose-compu/rustmaninoff/releases/download/v0.6.11/rustmaninoff-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "f780e73ac83a5803324fb65de31c65da3d2416c7a867de75d8c51f9e5ab7e8ea"
    end
    on_intel do
      url "https://github.com/jose-compu/rustmaninoff/releases/download/v0.6.11/rustmaninoff-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "381c91a91686b7ffb4b80df6b692793682c558f56796d5c5721d587adfb24696"
    end
  end

  def install
    bin.install "rustmaninoff"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rustmaninoff --version")
  end
end
