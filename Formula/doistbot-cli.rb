class DoistbotCli < Formula
  desc "Local self-review CLI for Doistbot"
  homepage "https://github.com/todoist/doistbot-app"
  # doistbot-cli-tarball-url
  url "https://registry.npmjs.org/@todoist/doistbot-cli/-/doistbot-cli-1.0.17.tgz"
  # doistbot-cli-tarball-sha256
  sha256 "ec7be783b12ae13ee197d1a5fa6083f64acdf123f0d64f1306c922a44e99dd0e"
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
