class DoistbotCli < Formula
  desc "Local self-review CLI for Doistbot"
  homepage "https://github.com/todoist/doistbot-app"
  # doistbot-cli-tarball-url
  url "https://registry.npmjs.org/@todoist/doistbot-cli/-/doistbot-cli-1.0.18.tgz"
  # doistbot-cli-tarball-sha256
  sha256 "66a5a2754da08b5ca623148f5cab9aad165634b46e5492593ce5c6a6d13c4854"
  license "UNLICENSED"

  depends_on "node"

  def install
    system Formula["node"].opt_bin/"npm", "install", *std_npm_args

    bin.mkpath
    libexec.glob("bin/*").each do |file|
      (bin/file.basename).write_env_script file, PATH: "#{Formula["node"].opt_bin}:$PATH"
    end
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/doistbot --version")
    assert_match version.to_s, shell_output("#{bin}/db --version")
  end
end
