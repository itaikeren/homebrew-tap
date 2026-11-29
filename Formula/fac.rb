class Fac < Formula
  desc "Fig-style autocomplete for the macOS terminal"
  homepage "https://github.com/itaikeren/fac"
  license "MIT"

  depends_on :macos

  on_arm do
    url "https://github.com/itaikeren/fac/releases/download/v0.1.1/fac-0.1.1-aarch64-apple-darwin.tar.gz"
    sha256 "6f62b9b52249c6b57d460a7a694528184009a92e12753a78bd873f6896be5fd9"
  end

  on_intel do
    url "https://github.com/itaikeren/fac/releases/download/v0.1.1/fac-0.1.1-x86_64-apple-darwin.tar.gz"
    sha256 "3f0414f93432d77565bac9532053eaec6c99bd5028d119cef9b89b9b542403e4"
  end

  def install
    bin.install "fac"
  end

  def caveats
    <<~EOS
      Run `fac init` to start fac in your terminals.
    EOS
  end

  test do
    assert_match "fac #{version}", shell_output("#{bin}/fac --version")
  end
end
