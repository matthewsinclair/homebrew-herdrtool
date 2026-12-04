class Herdrtool < Formula
  desc "Tools for Herdr: open a project's Herdr space from its own config"
  homepage "https://github.com/matthewsinclair/herdrtool"
  url "https://github.com/matthewsinclair/herdrtool.git",
      tag:      "v0.4.0",
      revision: "270c2960a919b70ce6a333004fba5477eeb06f7a"
  license "MIT"

  depends_on "jq"
  depends_on "yq"
  on_linux do
    depends_on "zsh"
  end

  def install
    libexec.install "bin", "VERSION"
    bin.install_symlink libexec/"bin/herdrtool"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/herdrtool --version")
  end
end
