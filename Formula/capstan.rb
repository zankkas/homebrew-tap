class Capstan < Formula
  include Language::Python::Virtualenv

  desc "Runner-agnostic safety and ops for AI coding agents"
  homepage "https://github.com/zankkas/capstan"
  url "https://github.com/zankkas/capstan/archive/refs/tags/v2.2.0.tar.gz"
  sha256 "cd44cbe680c9807b47db0d3561f01f851ba4c47bb1da52654ddcb8f487da0e83"
  license "MIT"

  depends_on "python@3.12"

  def install
    virtualenv_install_with_resources
  end

  test do
    assert_match "preflight", shell_output("#{bin}/capstan preflight --help")
  end
end
