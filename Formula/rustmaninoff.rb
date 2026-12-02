class Rustmaninoff < Formula
  desc "Checkov-compatible IaC scanner in a single Rust binary"
  homepage "https://github.com/jose-compu/rustmaninoff"
  version "0.6.12"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/jose-compu/rustmaninoff/releases/download/v0.6.12/rustmaninoff-aarch64-apple-darwin.tar.gz"
      sha256 "b006679afdd5b11dde791fa90e493437f606ba1811a6cf95f39170cddebae31f"
    end
    on_intel do
      url "https://github.com/jose-compu/rustmaninoff/releases/download/v0.6.12/rustmaninoff-x86_64-apple-darwin.tar.gz"
      sha256 "d2c0f036f7532142c9681c9b977c1aee140ff1927dfdb3de1cd5475639743c59"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/jose-compu/rustmaninoff/releases/download/v0.6.12/rustmaninoff-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "a62885d57b3f10dbdc04f3e5936e285147494a00c867e404becb8884710bf573"
    end
    on_intel do
      url "https://github.com/jose-compu/rustmaninoff/releases/download/v0.6.12/rustmaninoff-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "3f76fdd304144581edfe7af0d67c52aff7dc7421cdfd72bbd705f611bb8374e8"
    end
  end

  def install
    bin.install "rustmaninoff"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rustmaninoff --version")
  end
end
