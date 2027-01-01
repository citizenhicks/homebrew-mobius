class MobiusGateway < Formula
  desc "Headless host for möbius Bots and sessions"
  homepage "https://github.com/citizenhicks/mobius"
  url "https://github.com/citizenhicks/mobius/releases/download/mobius-gateway-v0.20.1/mobius-gateway-0.20.1-aarch64-apple-darwin.tar.gz"
  sha256 "5571f7facd59a5171cb3d4c1056b144c1945898de18c752982bbc2c2390d5d93"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
  end

  on_linux do
    depends_on arch: :x86_64
    on_intel do
      url "https://github.com/citizenhicks/mobius/releases/download/mobius-gateway-v0.20.1/mobius-gateway-0.20.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "33d5494cba5e2b6c2a45851237d15974f8c5f9531f02d081fdbea8de1ae9356a"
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
      Gateway 0.20.1 requires wire-6 clients and keeps storage 4. Before
      upgrading an older storage-3 installation, stop all writers, back up its
      configuration and both databases, and verify the offline conversion. See
      the release notes:
        https://github.com/citizenhicks/mobius/releases/tag/mobius-gateway-v0.20.1
      Run `mobius-gateway` to open gateway setup.
      Starting a newer gateway replaces an older running gateway automatically.
      Stop a running gateway with `mobius-gateway exit` before uninstalling.
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/mobius-gateway --version")
  end
end
