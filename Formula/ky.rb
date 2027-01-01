# Written by ky's release workflow (scripts/release/formula.sh in Yeshwanthyk/ky-durable); edits here are replaced.
class Ky < Formula
  desc "Your own durable agent on your Cloudflare account"
  homepage "https://github.com/Yeshwanthyk/ky-durable"
  version "0.2.17"

  on_macos do
    on_arm do
      url "https://github.com/Yeshwanthyk/ky-durable/releases/download/v0.2.17/ky-darwin-arm64.tar.gz"
      sha256 "fa4d5ae9934edd5943d89bbbd6278fb176a529cf1f42434a8b5b63ebefb0cecf"
    end
    on_intel do
      url "https://github.com/Yeshwanthyk/ky-durable/releases/download/v0.2.17/ky-darwin-x64.tar.gz"
      sha256 "cd55ac9e0eb0ac5d0dc9203d70309631b12e8cd24408e60ecd998883b6e3b592"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Yeshwanthyk/ky-durable/releases/download/v0.2.17/ky-linux-arm64.tar.gz"
      sha256 "276fc630821504a4d1908a84f66088bf64c95b16d7dfc9f344a2ce58fe160b65"
    end
    on_intel do
      url "https://github.com/Yeshwanthyk/ky-durable/releases/download/v0.2.17/ky-linux-x64.tar.gz"
      sha256 "497123ccd4908afc97498cf296e67a2cac0084b4467e337e34e95a0d3a6d5f2c"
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
