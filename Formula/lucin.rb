class Lucin < Formula
  include Language::Python::Virtualenv

  desc "Find what your AI agents can do that they shouldn't — before attackers do"
  homepage "https://lucin.pages.dev"
  url "https://files.pythonhosted.org/packages/7e/9c/4afdcd8967559e9de5b7bb96003e2599c43eaeccee604ad7ea10cb262c5c/lucin-0.1.1-py3-none-any.whl"
  sha256 "6e7b2908757903e7e45da360c241c56ed7559de82e4cb4c5eb93f02796844469"
  license "MIT"

  depends_on "python@3.12"

  # We resolve lucin + its dependencies from PyPI at install time via pip,
  # rather than hand-pinning every transitive dependency as a Homebrew
  # `resource` block (typical/expected in a personal tap; homebrew-core
  # would require the fully-pinned form). The url/sha256 above still pin
  # the exact wheel this formula was written against.
  def install
    venv = virtualenv_create(libexec, "python3.12")
    venv.pip_install "lucin==#{version}"
    bin.install_symlink libexec/"bin/lucin"
  end

  test do
    assert_match "lucin v#{version}", shell_output("#{bin}/lucin --version")
  end
end
