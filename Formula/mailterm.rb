class Mailterm < Formula
  desc "Your macOS Mail in the terminal"
  homepage "https://github.com/SOFTowaha/mailTerm"
  url "https://github.com/SOFTowaha/mailTerm/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "cb7078b9a1944944a8c43153f45a6643de759aa9e6b6cc43b86b27463c7927be"
  license "MIT"
  head "https://github.com/SOFTowaha/mailTerm.git", branch: "main"

  depends_on xcode: ["16.0", :build]
  depends_on macos: :sonoma

  def install
    system "swift", "build", "--disable-sandbox", "--configuration", "release"
    bin.install ".build/release/mt"
  end

  test do
    # Neither command needs access to your mail.
    assert_match "mt #{version}", shell_output("#{bin}/mt --version")
    assert_match "usage: mt", shell_output("#{bin}/mt --help")
  end
end
