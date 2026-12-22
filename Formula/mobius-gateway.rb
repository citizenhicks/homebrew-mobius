class MobiusGateway < Formula
  desc "Headless host for möbius Bots and sessions"
  homepage "https://github.com/citizenhicks/mobius"
  url "https://github.com/citizenhicks/mobius/releases/download/mobius-gateway-v0.18.16/mobius-gateway-0.18.16-aarch64-apple-darwin.tar.gz"
  sha256 "e4ac0afafa4fae3484b52eeaeda83b67fc4c71109743f0a1011690fee7e4b0be"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
  end

  on_linux do
    depends_on arch: :x86_64
    on_intel do
      url "https://github.com/citizenhicks/mobius/releases/download/mobius-gateway-v0.18.16/mobius-gateway-0.18.16-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "b3f4145cb2a8a3d5247e23f7f1825c457b87eb0005713cc48a84caa593fb2c98"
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
      Gateway 0.18.1 requires wire-4 clients and storage 4. Before upgrading a
      storage-3 installation, stop all writers, back up its configuration and
      both databases, and verify the offline conversion. See the release notes:
        https://github.com/citizenhicks/mobius/releases/tag/mobius-gateway-v0.18.1
      Run `mobius-gateway` to open gateway setup.
      Starting a newer gateway replaces an older running gateway automatically.
      Stop a running gateway with `mobius-gateway exit` before uninstalling.
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/mobius-gateway --version")
  end
end
