# Written by packaging/release.sh in the HighFive repository; do not edit here.
class Highfive < Formula
  desc "SSH agent that asks your phone to approve each use of a key"
  homepage "https://github.com/upsertco/homebrew-tap"
  url "https://github.com/upsertco/homebrew-tap/releases/download/highfive-v0.1.0/highfive-0.1.0-darwin-arm64.tar.gz"
  version "0.1.0"
  sha256 "e024e15be66263ed64092df91a332ba208d75556865f320f2dfbce599a7475a5"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "highfive"
    # git's gpg.ssh.program. The agent's own install leaves this link alone.
    bin.install_symlink "highfive" => "highfive-sign"
  end

  def caveats
    <<~EOS
      Start the agent, and restart it after every upgrade, with:
        highfive install

      It runs for your user at login. Stop and unload it with:
        highfive uninstall

      For git signing, set gpg.ssh.program to:
        #{HOMEBREW_PREFIX}/bin/highfive-sign
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/highfive version")
  end
end
