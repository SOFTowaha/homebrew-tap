class Calterm < Formula
  desc "View your macOS Calendar in the terminal"
  homepage "https://github.com/SOFTowaha/calTerm"
  url "https://github.com/SOFTowaha/calTerm/archive/refs/tags/v0.2.0.tar.gz"
  sha256 "54ccedbb77d109d7830f5595596b62da78f0763c2ba7d4d86ec9fdfc57862d75"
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
