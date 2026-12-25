cask "password-safe" do
  version "1.27.0"
  sha256 "a60028b7a46ab5ff1e8241b2ae0fbf2d6cf88aaf264b14dc53ad09184d371ebb"

  url "https://downloads.sourceforge.net/passwordsafe/PasswordSafe-macOS-#{version}-universal.dmg"
  name "pwsafe"
  desc "Open source password manager"
  homepage "https://pwsafe.org/"

  livecheck do
    url "https://sourceforge.net/projects/passwordsafe/rss?path=/Linux"
  end

  depends_on :macos

  app "pwsafe.app"

  zap trash: [
    "~/.pwsafe",
    "~/Library/Preferences/org.pwsafe.pwsafe.plist",
  ]
end
