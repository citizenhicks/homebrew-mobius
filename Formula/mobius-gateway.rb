class MobiusGateway < Formula
  desc "Headless host for möbius Bots and sessions"
  homepage "https://github.com/citizenhicks/mobius"
  url "https://github.com/citizenhicks/mobius/releases/download/mobius-gateway-v0.18.9/mobius-gateway-0.18.9-aarch64-apple-darwin.tar.gz"
  sha256 "0bb0eb6823c9e65ec1216fa2fdcce6bbdb71316d1737e4662e67cff027abc92a"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
  end

  on_linux do
    depends_on arch: :x86_64
    on_intel do
      url "https://github.com/citizenhicks/mobius/releases/download/mobius-gateway-v0.18.9/mobius-gateway-0.18.9-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "3079a10539e2dee637b1cd48f8a9c650f0eec77d1f309857ba0f8226ab53edcb"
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
