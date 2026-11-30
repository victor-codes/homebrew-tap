cask "tab-switcher" do
  version "1.2.0"
  sha256 "66e08d401c07436991edce0d5433be6df4256f657442defed7a61f117a6274da"

  url "https://github.com/victor-codes/tab-switcher/releases/download/v#{version}/TabSwitcher-#{version}.zip"
  name "Tab Switcher"
  desc "Most-recently-used tab switching for Safari"
  homepage "https://github.com/victor-codes/tab-switcher"

  depends_on macos: :sonoma

  app "Tab Switcher.app"

  uninstall quit: "xyz.ayovictor.tabswitcher"

  zap trash: [
    "~/Library/Containers/xyz.ayovictor.tabswitcher",
    "~/Library/Containers/xyz.ayovictor.tabswitcher.Extension",
    "~/Library/Group Containers/4V436AF4L4.tabswitcher",
  ]

  caveats <<~EOS
    If Safari is open, quit it (Cmd-Q) and open it again after installing or
    upgrading. Until then the extension can't reach the app.

    Open Tab Switcher once, then turn it on in Safari > Settings > Extensions
    and allow it on Other Websites.

    This build is not notarized. If macOS says it can't be opened, run:
      xattr -dr com.apple.quarantine "/Applications/Tab Switcher.app"
    and in Safari > Settings > Developer, turn on "Allow unsigned extensions"
    (Safari resets this each time it quits).
  EOS
end
