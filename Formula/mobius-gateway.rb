class MobiusGateway < Formula
  desc "Headless host for möbius Bots and sessions"
  homepage "https://github.com/citizenhicks/mobius"
  url "https://github.com/citizenhicks/mobius/releases/download/mobius-gateway-v0.19.0/mobius-gateway-0.19.0-aarch64-apple-darwin.tar.gz"
  sha256 "a5cd257cbe87ed9d52e0ea829aa487d6206ed0d362a1cf3e6d7578fcfed3d03d"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
  end

  on_linux do
    depends_on arch: :x86_64
    on_intel do
      url "https://github.com/citizenhicks/mobius/releases/download/mobius-gateway-v0.19.0/mobius-gateway-0.19.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "2627c23cd5007b627e7fd7020f8fad7a9cffacd27525705638810cc288ad9f17"
    end
  end

  def install
    libexec.install "mobius-gateway", "cloudflared"
    bin.install_symlink libexec/"mobius-gateway"
    man1.install Dir["share/man/man1/*.1"]
    pkgshare.install "LICENSE", "NOTICE", "cloudflared-LICENSE"
  end

  def caveats
    <<~EOS
      Gateway 0.19.0 requires wire-5 clients and keeps storage 4. Before
      upgrading an older storage-3 installation, stop all writers, back up its
      configuration and both databases, and verify the offline conversion. See
      the release notes:
        https://github.com/citizenhicks/mobius/releases/tag/mobius-gateway-v0.19.0
      Run `mobius-gateway` to open gateway setup.
      Starting a newer gateway replaces an older running gateway automatically.
      Stop a running gateway with `mobius-gateway exit` before uninstalling.
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/mobius-gateway --version")
  end
end
