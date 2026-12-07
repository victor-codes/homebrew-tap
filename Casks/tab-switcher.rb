cask "tab-switcher" do
  version "1.2.2"
  sha256 "a525ffec5c105fa719733568c6cb50abcddd38eb6a3dbb2b6cf96fa2d4968b21"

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
