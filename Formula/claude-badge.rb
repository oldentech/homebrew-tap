class ClaudeBadge < Formula
  desc "Colored profile badge for Claude Desktop windows and the macOS menu bar"
  homepage "https://github.com/oldentech/claude-badge"
  url "https://github.com/oldentech/claude-badge/archive/refs/tags/v0.3.2.tar.gz"
  sha256 "e12a6f2e6aa6ec2a76793f71b60c53043388c0ea71b64b6553df0dd2d23f1c82"
  license "MIT"
  head "https://github.com/oldentech/claude-badge.git", branch: "main"

  depends_on macos: :ventura

  def install
    # build.sh compiles with swiftc from the Xcode Command Line Tools. Sign ad hoc: the
    # build must not depend on, or wait for, the user's keychain.
    ENV["CLAUDE_BADGE_SIGN_IDENTITY"] = "-"
    system "./build.sh", prefix
  end

  service do
    run [opt_prefix/"Claude Badge.app/Contents/MacOS/ClaudeBadge"]
    run_type :immediate
    keep_alive false
  end

  def caveats
    <<~EOS
      Start Claude Badge now and at every login:
        brew services start claude-badge

      The app is at:
        #{opt_prefix}/Claude Badge.app

      Configuration: ~/.config/claude-badge/variants.json
      (created by "Open Configuration…" in the badge menu).

      If you use "Center on Active Pane", allow Claude Badge again after every
      upgrade: Claude Badge asks at launch. If the old entry blocks it, run
        tccutil reset Accessibility de.oldentech.claude-badge
      and restart Claude Badge.
    EOS
  end

  test do
    app = prefix/"Claude Badge.app"
    assert_predicate app/"Contents/MacOS/ClaudeBadge", :executable?
    assert_path_exists app/"Contents/Resources/AppIcon.icns"
    system "codesign", "--verify", app
  end
end
