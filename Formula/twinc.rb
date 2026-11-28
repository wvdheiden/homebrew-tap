class Twinc < Formula
  desc "Two-panel file manager for the terminal in classic DOS commander style"
  homepage "https://github.com/wvdheiden/twinc"
  url "https://github.com/wvdheiden/twinc/archive/refs/tags/v1.1.0.tar.gz"
  sha256 "acd9e876db02cb0086d3f507d4d07e7c933449c3666e0a2d3daff539cd1fa076"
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
