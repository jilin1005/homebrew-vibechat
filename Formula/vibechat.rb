class Vibechat < Formula
  desc "Native terminal chat with rooms, mentions and message search"
  homepage "https://linhanping.com/"
  version "0.1.0-dev.4"

  on_macos do
    on_arm do
      url "https://linhanping.com/vc/downloads/0.1.0-dev.4/vc-darwin-arm64", using: :nounzip
      sha256 "2f636c11bf69f4a2a81783d58810c44356752fe045e9e9137ed84972ca23920b"
    end
    on_intel do
      url "https://linhanping.com/vc/downloads/0.1.0-dev.4/vc-darwin-amd64", using: :nounzip
      sha256 "22aa4556407fe47d567d55d94738225c0c2ffd532be524ec6917337107087b14"
    end
  end

  on_linux do
    on_arm do
      url "https://linhanping.com/vc/downloads/0.1.0-dev.4/vc-linux-arm64", using: :nounzip
      sha256 "5afdd2c3d4b32b0199a38b3985351fbffdca0e74919b5b582063b0ce2fc52ae2"
    end
    on_intel do
      url "https://linhanping.com/vc/downloads/0.1.0-dev.4/vc-linux-amd64", using: :nounzip
      sha256 "2c1949c307786158cf057ffd9bf7ef645053cbe6f40e049294d042daa1b1a437"
    end
  end

  bottle do
    root_url "https://github.com/jilin1005/homebrew-vibechat/releases/download/v0.1.0-dev.4"
    sha256 cellar: :any_skip_relocation, arm64_sonoma: "d1d9e8dbc0467cbb8cbccebcebe5bcf3a4995818d3afddd632201131ceff93e9"
    sha256 cellar: :any_skip_relocation, sonoma: "cbccc71434db796035bf16e1e5ddd2b3d078952369483e823cfe485d95bb4787"
    sha256 cellar: :any_skip_relocation, arm64_linux: "b460a7d4e3cf55acc1e79d0f27202be09dffb09a45b7750341d73367b5a5acf3"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "ece40ae75abab6aaa2ee19bffd3ea93247f6c1fec494850716019f7b0c418f2a"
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
