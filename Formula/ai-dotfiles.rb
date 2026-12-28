class AiDotfiles < Formula
  include Language::Python::Virtualenv

  desc "Package manager for Claude Code configuration"
  homepage "https://github.com/pavel-gorlov/ai-dotfiles"
  url "https://github.com/pavel-gorlov/ai-dotfiles/archive/refs/tags/v0.9.0.tar.gz"
  sha256 "11d8bb456996165e77147a6f376fb9dd066cd809ba159b6a16797451bcedd0b8"
  license "MIT"

  depends_on "libyaml"
  depends_on "python@3.14"

  resource "click" do
    url "https://files.pythonhosted.org/packages/57/75/31212c6bf2503fdf920d87fee5d7a86a2e3bcf444984126f13d8e4016804/click-8.3.2.tar.gz"
    sha256 "14162b8b3b3550a7d479eafa77dfd3c38d9dc8951f6f69c78913a8f9a7540fd5"
  end

  resource "tomli-w" do
    url "https://files.pythonhosted.org/packages/19/75/241269d1da26b624c0d5e110e8149093c759b7a286138f4efd61a60e75fe/tomli_w-1.2.0.tar.gz"
    sha256 "2dd14fac5a47c27be9cd4c976af5a12d87fb1f0b4512f81d69cce3b35ae25021"
  end

  resource "pycparser" do
    url "https://files.pythonhosted.org/packages/cb/27/eeb9f307bf07060f3d9f9aa0fb8c15b01bdfded0a941e4b2719c7f94cacd/pycparser-3.12.tar.gz"
    sha256 "f03387877eab82ce01bbdfd0ba7252ee55a90b1c708d5129e2ce915475cf1db6"
  end

  resource "cffi" do
    url "https://files.pythonhosted.org/packages/9e/ef/008a1939e372c06329a3fce4279c02f328488f3526744906eeec3da7ad5f/cffi-2.1.1.tar.gz"
    sha256 "dd31f52ea1086513bb9df30f8fcee9b8918323ae067a3d5b78bc826a000712be"
  end

  resource "pyyaml" do
    url "https://files.pythonhosted.org/packages/05/8e/961c0007c59b8dd7729d542c61a4d537767a59645b82a0b521206e1e25c2/pyyaml-6.0.3.tar.gz"
    sha256 "d76623373421df22fb4cf8817020cbb7ef15c725b9d5e45f17e189bfc384190f"
  end

  resource "ada-url" do
    url "https://files.pythonhosted.org/packages/7f/eb/97004bcebc46d7b1075d68a45d1b616b2a94c0030360e7d2b4c381f14194/ada_url-4.1.1.tar.gz"
    sha256 "9d53ad7c72d31b0e33dddb692fe28c8c77b2a47e59e8d657b554432d71ac00b1"
  end

  def install
    virtualenv_install_with_resources
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ai-dotfiles --version")
    assert_match "--enable-target [pi]", shell_output("#{bin}/ai-dotfiles install --help")
  end
end
