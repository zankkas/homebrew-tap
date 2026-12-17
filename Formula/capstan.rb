class Capstan < Formula
  include Language::Python::Virtualenv

  desc "Runner-agnostic safety and ops for AI coding agents"
  homepage "https://github.com/zankkas/capstan"
  url "https://github.com/zankkas/capstan/archive/refs/tags/v2.0.2.tar.gz"
  sha256 "8458897b11459be68f15f6c6f27e05eff56dcc5d25a546ec10606536bbecd59d"
  license "MIT"

  depends_on "python@3.12"

  def install
    virtualenv_install_with_resources
  end

  test do
    assert_match "preflight", shell_output("#{bin}/capstan preflight --help")
  end
end
