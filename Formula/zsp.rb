class Zsp < Formula
  desc "Publish Android apps to Nostr relays for Zapstore"
  homepage "https://zapstore.dev"
  version "2.2.0"
  license "MIT"

  on_macos do
    depends_on arch: :arm64

    url "https://github.com/zapstore/zsp/releases/download/v2.2.0/zsp-2.2.0-darwin-arm64.tar.gz"
    sha256 "d8dabfeeca6738ba2c080d9b31aed08b258fdb8f8192018f4dbda6478b63b0a2"
  end

  on_linux do
    on_arm do
      url "https://github.com/zapstore/zsp/releases/download/v2.2.0/zsp-2.2.0-linux-arm64.tar.gz"
      sha256 "406c3403ef4492ad2ffd57e17e24cfcd4cb82dce31484129e2762acb8674f064"
    end
    on_intel do
      url "https://github.com/zapstore/zsp/releases/download/v2.2.0/zsp-2.2.0-linux-amd64.tar.gz"
      sha256 "0e0861ee2ec8f63dad759c625e8af29be81c622141809c65b7a1b8a66cc71102"
    end
  end

  def install
    bin.install "zsp"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/zsp --version")
  end
end
