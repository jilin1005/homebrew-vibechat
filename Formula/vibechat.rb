class Vibechat < Formula
  desc "Native terminal chat with rooms, mentions and message search"
  homepage "https://linhanping.com/"
  version "0.2.0"

  on_macos do
    on_arm do
      url "https://linhanping.com/vc/downloads/0.2.0/vc-darwin-arm64", using: :nounzip
      sha256 "df67825f516a122ed3bfc3aa7b3bf2cca714bcbf7fe8cc33730ef20948ef99e3"
    end
    on_intel do
      url "https://linhanping.com/vc/downloads/0.2.0/vc-darwin-amd64", using: :nounzip
      sha256 "d5343f28d31141777bd8fa3bf25fd72fb94a5b0b3dafafccf141a698f5b6d17b"
    end
  end

  on_linux do
    on_arm do
      url "https://linhanping.com/vc/downloads/0.2.0/vc-linux-arm64", using: :nounzip
      sha256 "b65b78cc9b31e0421e86f9bd8b0adce6ac7504d2b5399adc102cba93a0132a71"
    end
    on_intel do
      url "https://linhanping.com/vc/downloads/0.2.0/vc-linux-amd64", using: :nounzip
      sha256 "2e4e6816d230b1df2dc102d30699969644a6bb4d36f67b20082eef27929699ee"
    end
  end

  bottle do
    root_url "https://github.com/jilin1005/homebrew-vibechat/releases/download/v0.2.0"
    sha256 cellar: :any_skip_relocation, arm64_sonoma: "593edbc3904519a683c9ccc22a52951f02986f07fc4562170bbda17d4f335f7f"
    sha256 cellar: :any_skip_relocation, sonoma: "6b546e0a366e3b9894bd738ec1fffdeb27cc271154431c245bd7ace8ef52a7b9"
    sha256 cellar: :any_skip_relocation, arm64_linux: "23358b99c67b3ed6a91989b0ed44a7296e02528e2be5ee32a4fc47bf8e486429"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "70c22cc73097fd76e6f67c5ae5cefda57b038f145545c32a977bce340acf25a7"
  end

  def install
    libexec.install Dir["*"].fetch(0) => "vc"
    chmod 0755, libexec/"vc"
    (bin/"vc").write <<~SH
      #!/bin/sh
      if [ "$#" -eq 1 ]; then
        case "$1" in
          update) exec brew upgrade jilin1005/vibechat/vibechat ;;
          rollback) echo 'Homebrew 版本不支持 vc rollback。' >&2; exit 1 ;;
        esac
      fi
      exec "#{libexec}/vc" "$@"
    SH
  end

  test do
    assert_match "VibeChat v#{version} (", shell_output("#{bin}/vc version")
  end
end
