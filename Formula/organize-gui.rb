class OrganizeGui < Formula
  desc "Companion native macOS GUI for tfeldmann/organize (organize-tool v3)"
  homepage "https://github.com/dainslife/organize-gui"
  url "https://github.com/dainslife/organize-gui/archive/refs/tags/v0.8.2.tar.gz"
  sha256 "415d1b464a2e45b6d386bea5d4f11c7aeaec901b76eb904f7edbaaa3bf2946d3"
  license "MIT"

  depends_on "python@3.15"
  depends_on "python-tk@3.15"

  def install
    # tkinter ships in python-tk@3.15's site-packages, which a plain isolated
    # venv would not see — expose the system site-packages explicitly.
    system Formula["python@3.15"].opt_bin/"python3.15", "-m", "venv",
           "--system-site-packages", libexec
    system libexec/"bin"/"pip", "install", "."
    bin.install_symlink libexec/"bin"/"organize-gui"
  end

  def caveats
    <<~EOS
      This formula installs the GUI/CLI, not the upstream `organize` engine.
      Install it too:  uv tool install organize-tool   (or: pip install organize-tool)
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/organize-gui --version")
  end
end
