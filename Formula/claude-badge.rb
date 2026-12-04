class ClaudeBadge < Formula
  desc "Colored profile badge for Claude Desktop windows and the macOS menu bar"
  homepage "https://github.com/oldentech/claude-badge"
  url "https://github.com/oldentech/claude-badge/archive/refs/tags/v0.3.0.tar.gz"
  sha256 "0c9e9a45d04f50c4fb9dcb972cf9225936e9fd765f46849cab754fdf16edc644"
  license "MIT"
  head "https://github.com/oldentech/claude-badge.git", branch: "main"

  depends_on macos: :ventura

  def install
    # build.sh compiles with swiftc from the Xcode Command Line Tools and signs ad hoc.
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

      If you use "Center on Active Pane", switch Claude Badge off and on again in
      System Settings > Privacy & Security > Accessibility after every upgrade.
    EOS
  end

  test do
    app = prefix/"Claude Badge.app"
    assert_predicate app/"Contents/MacOS/ClaudeBadge", :executable?
    assert_path_exists app/"Contents/Resources/AppIcon.icns"
    system "codesign", "--verify", app
  end
end
