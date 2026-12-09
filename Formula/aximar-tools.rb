class AximarTools < Formula
  desc "Maxima language server, debug adapter and MCP server from the Aximar project"
  homepage "https://github.com/cmsd2/aximar"
  license "GPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/cmsd2/aximar/releases/download/tools-v0.8.0/aximar-tools-aarch64-apple-darwin.tar.gz"
      sha256 "aa8109fe3bb2fd4e7f3b04ff116a47ae08984667cbc38effb3123f4fcdb7f762"
    end
    on_intel do
      url "https://github.com/cmsd2/aximar/releases/download/tools-v0.8.0/aximar-tools-x86_64-apple-darwin.tar.gz"
      sha256 "c3d98c7a3640a0a6540f583f68569aafaa135455b22f25a04aea9ee085c77d00"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/cmsd2/aximar/releases/download/tools-v0.8.0/aximar-tools-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "0c1f9ea1ca2eea6ac82325538cf9eaef208184b0e212792bfa60830f6e440fa7"
    end
    on_intel do
      url "https://github.com/cmsd2/aximar/releases/download/tools-v0.8.0/aximar-tools-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "84a6230469e4dbcbff7ea9352f59e4e1117aad6c6cb9c0b0ec4a1a10cd62563f"
    end
  end

  def install
    bin.install "maxima-lsp", "maxima-dap", "aximar-mcp"
  end

  test do
    assert_predicate bin/"maxima-lsp", :executable?
    assert_predicate bin/"maxima-dap", :executable?
    assert_predicate bin/"aximar-mcp", :executable?
  end
end
