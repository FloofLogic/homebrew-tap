class Floofclaw < Formula
  desc "Tiny C runtime for durable AI agents"
  homepage "https://floofclaw.com/"
  url "https://github.com/FloofLogic/Floofclaw/releases/download/v0.33.0/floofclaw-v0.33.0-darwin-arm64.tar.gz"
  sha256 "46437c24b16217f9f05f26f827c926ef756632752bc253f18a0e5fa3e8ed25d8"
  license "Apache-2.0"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "bin/fclaw"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/fclaw --version -h")
  end
end
