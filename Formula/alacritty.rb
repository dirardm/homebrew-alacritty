class Alacritty < Formula
  desc "GPU-accelerated terminal emulator"
  homepage "https://github.com/alacritty/alacritty"
  license "Apache-2.0"

  head "https://github.com/alacritty/alacritty.git", branch: "master"

  depends_on "rust" => :build
  depends_on "cmake" => :build
  depends_on "pkg-config" => :build
  depends_on "freetype"
  depends_on "fontconfig"

  def install
    system "cargo", "build", "--release"
    bin.install "target/release/alacritty"
  end

  test do
    assert_match "alacritty", shell_output("#{bin}/alacritty --version")
  end
end

