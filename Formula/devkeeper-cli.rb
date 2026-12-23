class DevkeeperCli < Formula
  desc "Command-line package and vulnerability audit tool with a local web interface"
  homepage "https://github.com/liaw-boy/DevKeeper"
  url "https://github.com/liaw-boy/DevKeeper/releases/download/v1.4.1/devkeeper-cli-linux-x86_64.tar.gz"
  sha256 "cdd1e0b1f93a3430a51054ea1fba27cb5bfef68209c88c0209f2ab647d96ff76"

  # Only a prebuilt Linux x86_64 binary is published for now.
  depends_on arch: :x86_64
  depends_on :linux

  def install
    bin.install "devkeeper-cli"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/devkeeper-cli version")
  end
end
