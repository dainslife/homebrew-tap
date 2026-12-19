class OrganizeGui < Formula
  include Language::Python::Virtualenv

  desc "Companion native macOS GUI for tfeldmann/organize (organize-tool v3)"
  homepage "https://github.com/dainslife/organize-gui"
  url "https://github.com/dainslife/organize-gui/archive/refs/tags/v0.11.0.tar.gz"
  sha256 "c51a62bd7c918a0b0fb3fde60d056beedebaa7a861cfa668dd373058240f6afd"
  license "MIT"
  head "https://github.com/dainslife/organize-gui.git", branch: "main"

  livecheck do
    url :stable
    strategy :github_latest
  end

  # organize-tool 3.4.0 is pinned via the `organize-tool` resource below.
  # These build/runtime dependencies mirror homebrew-core's organize-tool
  # formula so the pyobjc and pydantic/cryptography builds stay compatible.
  depends_on "cmake" => :build
  depends_on "ninja" => :build # for macos-tags
  depends_on "rust" => :build
  depends_on "cryptography" => :no_linkage
  depends_on "freetype"
  depends_on "libyaml"
  depends_on "openjpeg"
  depends_on "pydantic" => :no_linkage
  depends_on "python-tk@3.15"
  depends_on "python@3.15"

  on_macos do
    depends_on "llvm" => :build if DevelopmentTools.clang_build_version <= 1699
  end

  fails_with :clang do
    build 1699
    cause "pyobjc-core uses `-fdisable-block-signature-string`"
  end

  pypi_packages exclude_packages: ["cryptography", "pydantic", "pyobjc"],
                extra_packages:   %w[organize-harness organize-tool pyobjc-core pyobjc-framework-cocoa]

  resource "arrow" do
    url "https://files.pythonhosted.org/packages/b9/33/032cdc44182491aa708d06a68b62434140d8c50820a087fac7af37703357/arrow-1.4.0.tar.gz"
    sha256 "ed0cc050e98001b8779e84d461b0098c4ac597e88704a655582b21d116e526d7"
  end

  resource "charset-normalizer" do
    url "https://files.pythonhosted.org/packages/33/1c/f41d4e74c28ab327ff3acd36053f7ea506c55872d7a90b0fa71aa3ab0c89/charset_normalizer-3.5.2.tar.gz"
    sha256 "39de2a259fc954455c57274dc94c79d5842774e1247a016aff30bc0efed0f4ef"
  end

  resource "docopt-ng" do
    url "https://files.pythonhosted.org/packages/e4/50/8d6806cf13138127692ae6ff79ddeb4e25eb3b0bcc3c1bd033e7e04531a9/docopt_ng-0.9.0.tar.gz"
    sha256 "91c6da10b5bb6f2e9e25345829fb8278c78af019f6fc40887ad49b060483b1d7"
  end

  resource "docx2txt" do
    url "https://files.pythonhosted.org/packages/ea/07/4486a038624e885e227fe79111914c01f55aa70a51920ff1a7f2bd216d10/docx2txt-0.9.tar.gz"
    sha256 "18013f6229b14909028b19aa7bf4f8f3d6e4632d7b089ab29f7f0a4d1f660e28"
  end

  resource "exifread" do
    url "https://files.pythonhosted.org/packages/e2/4e/d8fce8810d819db47f5b159e75223511c5ccd7ad07c2feca64cf7fab2477/exifread-3.5.1.tar.gz"
    sha256 "9f998f80d3062741c976dfc4fd033424bc40932937994e4d2181eb70c4b6aedd"
  end

  resource "jinja2" do
    url "https://files.pythonhosted.org/packages/df/bf/f7da0350254c0ed7c72f3e33cef02e048281fec7ecec5f032d4aac52226b/jinja2-3.1.6.tar.gz"
    sha256 "0137fb05990d35f1275a587e9aee6d56da821fc83491a0fb838183be43f66d6d"
  end

  resource "macos-tags" do
    url "https://files.pythonhosted.org/packages/d4/6e/e0b2ea37ef831a5c6b5aebbd14701d96d9dc061f04a867b05335a4bc099d/macos-tags-1.5.1.tar.gz"
    sha256 "f144c5bc05d01573966d8aca2483cb345b20b76a5b32e9967786e086a38712e7"
  end

  resource "markdown-it-py" do
    url "https://files.pythonhosted.org/packages/16/fc/cee2c45553c9a9bf77d8b0c391560c556d7ed756b1f0bb35eb5d48db09ea/markdown_it_py-4.3.0.tar.gz"
    sha256 "91a58fa5b72c71a40cf7177250fd767480d7a2bb3ac426ccfb76fb90305fdaaa"
  end

  resource "markupsafe" do
    url "https://files.pythonhosted.org/packages/38/9b/e422a865e1d5d57d0e509b4e0bf1c1a70a7f6382c29a5aa428df994c8bc8/markupsafe-3.0.4.tar.gz"
    sha256 "2e9ad7dd851bf45fab9f75cbff4cb493fee9979e8d8c7c9c3ee119022518edd6"
  end

  resource "mdfind-wrapper" do
    url "https://files.pythonhosted.org/packages/0e/74/148968c2665c0f2db1fbd470fbb454b1f808ea5d4cb8d75bc99f451d0ece/mdfind-wrapper-0.1.5.tar.gz"
    sha256 "c0dbd5bc99c6d1fb4678bfa1841a3380ccac61e9b43a26a8d658aa9cafe27441"
  end

  resource "mdurl" do
    url "https://files.pythonhosted.org/packages/d6/54/cfe61301667036ec958cb99bd3efefba235e65cdeb9c84d24a8293ba1d90/mdurl-0.1.2.tar.gz"
    sha256 "bb413d29f5eea38f31dd4754dd7377d4465116fb207585f97bf925588687c1ba"
  end

  resource "natsort" do
    url "https://files.pythonhosted.org/packages/e2/a9/a0c57aee75f77794adaf35322f8b6404cbd0f89ad45c87197a937764b7d0/natsort-8.4.0.tar.gz"
    sha256 "45312c4a0e5507593da193dedd04abb1469253b601ecaf63445ad80f0a1ea581"
  end

  resource "organize-harness" do
    url "https://files.pythonhosted.org/packages/92/7e/5aab9ce95813f13af0761905c946beb5532dd8ccc0b907e930c7c546dc46/organize_harness-1.0.0.tar.gz"
    sha256 "3d985b8ddcd7261445e94d708ef125fc8987e01138456ec30be73d344352dc3f"
  end

  resource "organize-tool" do
    url "https://files.pythonhosted.org/packages/2a/b7/c433d4b6ad1a680632980b419718746464720539bd0834037e197e0d5678/organize_tool-3.4.0.tar.gz"
    sha256 "6b6478f8413814d03e704a17f8a39fe2aec796cb50a6b498c229315f3c70e9bc"
  end

  resource "pdfminer-six" do
    url "https://files.pythonhosted.org/packages/34/a4/5cec1112009f0439a5ca6afa8ace321f0ab2f48da3255b7a1c8953014670/pdfminer_six-20260107.tar.gz"
    sha256 "96bfd431e3577a55a0efd25676968ca4ce8fd5b53f14565f85716ff363889602"
  end

  resource "platformdirs" do
    url "https://files.pythonhosted.org/packages/d7/9a/8475be631fb33ca1466915e70fd594c42a4e84b512db650eaa14f90fe75d/platformdirs-4.14.5.tar.gz"
    sha256 "32e9921db7385aa8169bee4fe9501923e5715ba9fb7ea3b9c69b0d8e0639f7a1"
  end

  resource "pygments" do
    url "https://files.pythonhosted.org/packages/49/2e/ced460408999b33da6b31b0021b0f37d329e202d4169aeb164493778f25b/pygments-2.21.0.tar.gz"
    sha256 "610ca751c9bc2492b38eb9a38a7fbc93edbbb2d7182edaf34e66ae493dee5c8c"
  end

  resource "pyobjc-core" do
    url "https://files.pythonhosted.org/packages/83/58/7bab095330b8893e1ac58f3cf9710462c3242b600f8fa5db0d5dda795775/pyobjc_core-13.0.tar.gz"
    sha256 "ffe154462d14aa4852f424e9116f17b5f8d44f78fc0f6c4727e721a5fa7177da"
  end

  resource "pyobjc-framework-cocoa" do
    url "https://files.pythonhosted.org/packages/30/50/55a8779d35f1f86d795264cbd6fe62e35b2cf4fb8343fc888e99268c988a/pyobjc_framework_cocoa-13.0.tar.gz"
    sha256 "bb7a23941fc8d7866578dbc84e56140efd343a1d28510f530dd1dbf80807daf4"
  end

  resource "python-dateutil" do
    url "https://files.pythonhosted.org/packages/18/39/b3927f3616f6223832f9b760e4208e8a7c7e1dea2b4d9ad7d32a5d214c3a/python_dateutil-4.0.0.tar.gz"
    sha256 "d7295ff14fdc0f92f662100bfb6c551d160ca090f2939f1ec5b9794265c03f06"
  end

  resource "pyyaml" do
    url "https://files.pythonhosted.org/packages/76/b8/c0b780928e2fb1c87e9e375818c6f121da2398b071012d1747be300b83f4/pyyaml-6.0.4.tar.gz"
    sha256 "e24bf71af8a432d7808fabff134d38dfe16d3cbb41f2873bb4b1e42422de0a1a"
  end

  resource "rich" do
    url "https://files.pythonhosted.org/packages/c0/8f/0722ca900cc807c13a6a0c696dacf35430f72e0ec571c4275d2371fca3e9/rich-15.0.0.tar.gz"
    sha256 "edd07a4824c6b40189fb7ac9bc4c52536e9780fbbfbddf6f1e2502c31b068c36"
  end

  resource "send2trash" do
    url "https://files.pythonhosted.org/packages/aa/9c/41c11853a5fb67b4639993a628182d326ffe4327eb28a125d202fb49950f/send2trash-2.2.0.tar.gz"
    sha256 "e0ac412073f7984288908d9d8b8d13c82be69a615bb513d948fa2f053447970a"
  end

  resource "simplematch" do
    url "https://files.pythonhosted.org/packages/d4/c5/209aa49f6c366f5b1d80e9eef2f75270079df3c9dec4658e0716e4bcd6ab/simplematch-1.4.tar.gz"
    sha256 "55a77278b3d0686cb38e3ffe5a326a5f59c2995f1ba1fa1a4f68872c17caf4cb"
  end

  resource "tzdata" do
    url "https://files.pythonhosted.org/packages/7a/29/6a1391d31cd00ff9e927215a224a880e1e84e826b64ba80a499e51c074d8/tzdata-2026.6.tar.gz"
    sha256 "85d2cd9c09f81f0bb29db27759fc83af4f1e620efb814f8c5bf8b4cc4feece6d"
  end

  resource "xattr" do
    url "https://files.pythonhosted.org/packages/91/ac/5898d1811abc88c3710317243168feff61ce12be220b9c92ee045ecd66c4/xattr-0.9.9.tar.gz"
    sha256 "09cb7e1efb3aa1b4991d6be4eb25b73dc518b4fe894f0915f5b0dcede972f346"
  end

  def install
    if OS.mac?
      # Help pyobjc-framework-cocoa pick the correct SDK after removing
      # -isysroot from the Python formula, and make pyobjc-core detect the
      # SDK that superenv compiles with.
      ENV.append_to_cflags "-isysroot #{MacOS.sdk_path}"
      ENV["SDKROOT"] = MacOS.sdk_path
      without = []
    else
      # pyobjc and macOS-only file-attribute helpers are not needed on Linux.
      without = resources.filter_map { |resource| resource.name if resource.name.start_with?("pyobjc") }
      without += %w[macos-tags mdfind-wrapper xattr]
    end

    # Match homebrew-core's organize-tool Python minor. A private venv keeps
    # organize-tool and the GUI out of the user's global site-packages; the
    # pydantic/cryptography formulae are exposed through Homebrew's .pth shim.
    venv = virtualenv_create(libexec, "python3.15", system_site_packages: false)
    venv.pip_install resources.reject { |resource| without.include?(resource.name) }
    venv.pip_install buildpath

    # Expose exactly one launcher and never shadow a global `organize` CLI.
    # Prepending libexec/bin to PATH also lets older organize-gui builds find
    # the bundled engine through shutil.which().
    (bin/"organize-gui").write <<~SH
      #!/bin/bash
      set -euo pipefail
      export PATH="#{libexec}/bin:${PATH:-/usr/bin:/bin}"
      exec "#{libexec}/bin/organize-gui" "$@"
    SH
    (bin/"organize-gui").chmod 0755

    # Defensive: pip_install (not pip_install_and_link) does not link console
    # scripts, but never allow an `organize` symlink to appear in bin/.
    (bin/"organize").unlink if (bin/"organize").exist?
  end

  def caveats
    <<~EOS
      organize-tool (the organize engine) is bundled in this formula's private
      virtualenv:

        #{opt_libexec}/bin/organize

      The GUI uses this engine automatically. It is intentionally not linked
      into #{HOMEBREW_PREFIX}/bin, so an existing global `organize` command is
      left untouched.

      To use a pipx/uv-managed engine instead, open:
        Settings / About -> Engine / Binary Path

      Existing organize config files are read on startup and are never
      overwritten unless you explicitly save in the editor.
    EOS
  end

  test do
    # Keep the test away from the real user's organize config and log files.
    ENV["HOME"] = testpath.to_s

    assert_match(/organize-gui \d+\.\d+\.\d+/, shell_output("#{bin}/organize-gui --version"))

    # The engine must exist inside the private venv and run cleanly.
    assert_predicate libexec/"bin/organize", :executable?
    assert_match(/organize v\d+\.\d+/, shell_output("#{libexec}/bin/organize --version"))

    # Only the GUI launcher may be exposed; a global organize CLI stays intact.
    refute_path_exists bin/"organize"

    # The GUI entrypoint and external harness import without opening a window.
    system libexec/"bin/python", "-c", "import organize_gui.cli, organize_gui.gui, organize_harness, organize"

    # The installed standalone harness must match the app's pinned SHA-256 manifest.
    verify_cmd = "from organize_gui.harness_runtime import verify_builtin_harness; verify_builtin_harness()"
    system libexec/"bin/python", "-c", verify_cmd

    # organize-gui >= 0.9.0 ships the resolver; confirm it selects the engine
    # inside this formula's venv rather than an unrelated global install.
    resolver_test = testpath/"resolver_test.py"
    resolver_test.write <<~PY
      from organize_gui.engine import resolve_engine
      engine = resolve_engine().engine
      assert engine is not None, "no organize engine resolved"
      print(engine.path)
      print(engine.version)
    PY
    if libexec.glob("lib/python*/site-packages/organize_gui/engine.py").any?
      resolver_output = shell_output("#{libexec}/bin/python #{resolver_test}")
      assert_includes resolver_output, (libexec/"bin/organize").to_s
      assert_match(/3\.\d+\.\d+/, resolver_output)
    end
  end
end
