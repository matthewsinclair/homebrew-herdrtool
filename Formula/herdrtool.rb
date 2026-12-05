class Herdrtool < Formula
  desc "Tools for Herdr: open spaces from their config, and act on many terminals"
  homepage "https://github.com/matthewsinclair/herdrtool"
  url "https://github.com/matthewsinclair/herdrtool.git",
      tag:      "v0.5.0",
      revision: "0dea52406063ccb395107d02935a365916325591"
  license "MIT"

  depends_on "jq"
  depends_on "yq"
  on_linux do
    depends_on "zsh"
  end

  def install
    libexec.install "bin", "lib", "VERSION"
    bin.install_symlink libexec/"bin/herdrtool"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/herdrtool --version")
  end
end
