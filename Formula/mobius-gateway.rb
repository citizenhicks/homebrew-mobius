class MobiusGateway < Formula
  desc "Headless host for möbius Bots and sessions"
  homepage "https://github.com/citizenhicks/mobius"
  url "https://github.com/citizenhicks/mobius/releases/download/mobius-gateway-v0.18.6/mobius-gateway-0.18.6-aarch64-apple-darwin.tar.gz"
  sha256 "902862a79e4aa4f465f095690f13fee10756aec2615ca4a34ca3e111d67b57c4"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
  end

  on_linux do
    depends_on arch: :x86_64
    on_intel do
      url "https://github.com/citizenhicks/mobius/releases/download/mobius-gateway-v0.18.6/mobius-gateway-0.18.6-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "b0bd69c8c9156d2852c5361be61db96532a523fa39be5a46112cad6fe59c7375"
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
