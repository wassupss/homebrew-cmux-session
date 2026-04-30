# cmux-session Homebrew Formula
#
# HOW TO UPDATE sha256 AFTER RELEASE:
#   1. Create and push the release tag:
#        git tag v0.1.0 && git push origin v0.1.0
#   2. Download the tarball GitHub generates:
#        curl -L https://github.com/wassupss/cmux-session/archive/refs/tags/v0.1.0.tar.gz \
#          -o cmux-session-v0.1.0.tar.gz
#   3. Compute the hash:
#        shasum -a 256 cmux-session-v0.1.0.tar.gz
#   4. Replace PLACEHOLDER_UPDATE_AFTER_RELEASE below with the printed hash.
#
# HOW TO DEPLOY TO TAP REPO (wassupss/homebrew-cmux-session):
#   1. Clone the tap repo:
#        git clone https://github.com/wassupss/homebrew-cmux-session
#        cd homebrew-cmux-session
#   2. Copy this file into the Formula/ directory:
#        mkdir -p Formula
#        cp /path/to/cmux-session/Formula/cmux-session.rb Formula/
#   3. Commit and push:
#        git add Formula/cmux-session.rb
#        git commit -m "Add cmux-session formula v0.1.0"
#        git push origin main
#
# INSTALL COMMAND FOR USERS:
#   brew tap wassupss/cmux-session
#   brew install cmux-session

class CmuxSession < Formula
  include Language::Python::Virtualenv

  desc "Save and restore cmux terminal workspace sessions"
  homepage "https://github.com/wassupss/cmux-session"
  url "https://github.com/wassupss/cmux-session/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "3e9da04d9624c524f39984b1de7d17141a2f6ff2aea9ec22413c1e81f83175ae"
  license "MIT"
  head "https://github.com/wassupss/cmux-session.git", branch: "main"

  depends_on "python@3.11"
  depends_on :macos  # cmux is macOS only

  def install
    virtualenv_install_with_resources
  end

  test do
    assert_match "0.1.0", shell_output("#{bin}/cmux-session --version")
    # Test list command works without cmux running
    output = shell_output("#{bin}/cmux-session list 2>&1")
    assert_match(/No saved sessions|session/i, output)
  end
end
