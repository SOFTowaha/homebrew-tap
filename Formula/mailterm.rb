class Mailterm < Formula
  desc "Your macOS Mail in the terminal"
  homepage "https://github.com/SOFTowaha/mailTerm"
  url "https://github.com/SOFTowaha/mailTerm/archive/refs/tags/v0.2.0.tar.gz"
  sha256 "614b02f4fcb00619fff0157084664c296b942d8d8a318a1238895cc2c781f834"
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
