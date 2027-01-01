# Written by ky's release workflow (scripts/release/formula.sh in Yeshwanthyk/ky-durable); edits here are replaced.
class Ky < Formula
  desc "Your own durable agent on your Cloudflare account"
  homepage "https://github.com/Yeshwanthyk/ky-durable"
  version "0.2.16"

  on_macos do
    on_arm do
      url "https://github.com/Yeshwanthyk/ky-durable/releases/download/v0.2.16/ky-darwin-arm64.tar.gz"
      sha256 "bfbf2a0b1e69476a02e3d285ff33bea5c9f8294197cab05c8a3919f4b4ff99b9"
    end
    on_intel do
      url "https://github.com/Yeshwanthyk/ky-durable/releases/download/v0.2.16/ky-darwin-x64.tar.gz"
      sha256 "8e752a19f9ba6344a0a2ea1b630a73c2b28f9acb26d1ddae096fe06b213a4ae7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Yeshwanthyk/ky-durable/releases/download/v0.2.16/ky-linux-arm64.tar.gz"
      sha256 "62d0576d9a1c8f378f1b392bc87c12f21bb058f6cb071392f98e7b32a3942109"
    end
    on_intel do
      url "https://github.com/Yeshwanthyk/ky-durable/releases/download/v0.2.16/ky-linux-x64.tar.gz"
      sha256 "23c40312c2abe241aecfda0372777a4edae091cf89b9a3437bae48e8af2b3c10"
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
