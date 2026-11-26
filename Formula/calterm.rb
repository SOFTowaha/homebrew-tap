class Calterm < Formula
  desc "View your macOS Calendar in the terminal"
  homepage "https://github.com/SOFTowaha/calTerm"
  url "https://github.com/SOFTowaha/calTerm/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "3f8df56cffd68602526148c47a4715438ea5d1009bad1825f0e4654b8d8b9e62"
  license "MIT"
  head "https://github.com/SOFTowaha/calTerm.git", branch: "main"

  depends_on xcode: ["16.0", :build]
  depends_on macos: :sonoma

  conflicts_with "chart-testing", because: "both install a `ct` binary"
  conflicts_with "coreos-ct", because: "both install a `ct` binary"

  def install
    system "swift", "build", "--disable-sandbox", "--configuration", "release"
    bin.install ".build/release/ct"
  end

  test do
    # Neither command needs calendar access.
    assert_match "ct #{version}", shell_output("#{bin}/ct --version")
    assert_match "usage: ct", shell_output("#{bin}/ct --help")
  end
end
