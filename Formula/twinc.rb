class Twinc < Formula
  desc "Two-panel file manager for the terminal in classic DOS commander style"
  homepage "https://github.com/wvdheiden/twinc"
  url "https://github.com/wvdheiden/twinc/archive/refs/tags/v1.2.0.tar.gz"
  sha256 "33fdb8d1d9bc49346a420063c8a6ee7ead37a13bb138750ee21640fb63b1dd23"
  license "MIT"
  head "https://github.com/wvdheiden/twinc.git", branch: "main"

  depends_on :macos

  def install
    system "make", "CXX=#{ENV.cxx}"
    system "make", "install", "PREFIX=#{prefix}"
  end

  def caveats
    <<~EOS
      To start twinc with `ncm` and have your shell follow the last directory
      when you quit, add this to ~/.zshrc or ~/.bashrc:

        source #{opt_pkgshare}/ncm.sh
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/twinc --version")
  end
end
