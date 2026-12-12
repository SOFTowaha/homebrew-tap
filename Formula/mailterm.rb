class Mailterm < Formula
  desc "Your macOS Mail in the terminal"
  homepage "https://github.com/SOFTowaha/mailTerm"
  url "https://github.com/SOFTowaha/mailTerm/archive/refs/tags/v0.3.1.tar.gz"
  sha256 "bc5caffde46982c472b857a7b7bfc778115b78424cf73b7390d74385d44dd8bc"
  license "MIT"
  head "https://github.com/SOFTowaha/mailTerm.git", branch: "main"

  depends_on xcode: ["16.0", :build]
  depends_on macos: :sonoma

  def install
    system "swift", "build", "--disable-sandbox", "--configuration", "release"
    bin.install ".build/release/mt"
    man1.install "man/mt.1"
  end

  test do
    # Neither command needs access to your mail.
    assert_match "mt #{version}", shell_output("#{bin}/mt --version")
    assert_match "usage: mt", shell_output("#{bin}/mt --help")
  end
end
