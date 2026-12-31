# Written by ky's release workflow (scripts/release/formula.sh in Yeshwanthyk/ky-durable); edits here are replaced.
class Ky < Formula
  desc "Your own durable agent on your Cloudflare account"
  homepage "https://github.com/Yeshwanthyk/ky-durable"
  version "0.2.15"

  on_macos do
    on_arm do
      url "https://github.com/Yeshwanthyk/ky-durable/releases/download/v0.2.15/ky-darwin-arm64.tar.gz"
      sha256 "d8a413af1e8ca73570c1a70b73e3dca7597ad27d3cef76235117725b49c90db0"
    end
    on_intel do
      url "https://github.com/Yeshwanthyk/ky-durable/releases/download/v0.2.15/ky-darwin-x64.tar.gz"
      sha256 "07b7fafd91265abe40a2d59a705b84e1b2e1fa7b9e02de597ef10e1e43b41743"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Yeshwanthyk/ky-durable/releases/download/v0.2.15/ky-linux-arm64.tar.gz"
      sha256 "c667b386b5a9f9a92b49d960b9c2b574bc579cd14084f9bd8566f3ae898b1702"
    end
    on_intel do
      url "https://github.com/Yeshwanthyk/ky-durable/releases/download/v0.2.15/ky-linux-x64.tar.gz"
      sha256 "24576e32f396bd9f335a05de9aadcb965315328adbf20c6779255490337d1f48"
    end
  end

  def install
    bin.install "ky"
  end

  def caveats
    <<~EOS
      Then run: ky init

      Another program can be named ky too. If `ky --version` doesn't say (ky-durable-cli),
      that one comes first on your PATH: run this one as #{opt_bin}/ky, or put
      #{HOMEBREW_PREFIX}/bin before its folder on your PATH.
    EOS
  end

  test do
    assert_match "ky #{version} (ky-durable-cli)", shell_output("#{bin}/ky --version")
  end
end
