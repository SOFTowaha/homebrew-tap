class Mailterm < Formula
  desc "Your macOS Mail in the terminal"
  homepage "https://github.com/SOFTowaha/mailTerm"
  url "https://github.com/SOFTowaha/mailTerm/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "ffb8640e6aa52dd65766bdde3108a17df046e7a37646750827dfcce523cfb51a"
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
