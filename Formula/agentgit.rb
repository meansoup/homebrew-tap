class Agentgit < Formula
  desc "TUI Code Checker for AI Agent workflows"
  homepage "https://github.com/meansoup/agentgit"
  url "https://github.com/meansoup/agentgit/archive/refs/heads/main.tar.gz"
  version "0.1.0"
  # sha256 "placeholder" # Update this after tagging a release

  depends_on "go" => :build

  def install
    system "go", "build", "-o", bin/"agentgit", "main.go"
  end

  test do
    system "#{bin}/agentgit", "--help"
  end
end
