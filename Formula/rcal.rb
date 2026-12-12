class Rcal < Formula
  desc "Modern terminal calendar"
  homepage "https://github.com/tfmalt/rcal"
  url "https://github.com/tfmalt/rcal/archive/581cc8f833a700a0c1edafdbb41c156bfd0cd51b.tar.gz"
  version "26.12.1114"
  sha256 "1aba301c8f61b66e0e72fc267b5913a169578b87168109894eb1052262cc067f"
  license "MIT"

  depends_on "rust" => :build

  def install
    system "cargo", "install", *std_cargo_args
    generate_completions_from_executable(bin/"rcal", "--completions")
    (man1/"rcal.1").write Utils.safe_popen_read(bin/"rcal", "--man")
  end

  test do
    assert_equal "rcal #{version}", shell_output("#{bin}/rcal --version").strip
    assert_match "December 2026", shell_output("#{bin}/rcal 12 2026")
  end
end
