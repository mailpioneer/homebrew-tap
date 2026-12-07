cask "mailpioneer" do
  version "2.1.62"
  sha256 "ecb5e4e37221a6271bed34c6122a76974d40e5ebebe95823aa547eaec2beafa9"

  url "https://mailpioneer.com/download/MailPioneer-#{version}.dmg"
  name "MailPioneer"
  desc "Native email client with large file transfer, documents and team chat"
  homepage "https://mailpioneer.com/"

  livecheck do
    url "https://mailpioneer.com/surum.json"
    strategy :json do |json|
      json["version"]
    end
  end

  auto_updates true
  depends_on macos: :sequoia

  app "MailPioneer.app"

  zap trash: [
    "~/Library/Application Support/MailPioneer",
    "~/Library/Caches/tr.dot.mail.mac",
    "~/Library/HTTPStorages/tr.dot.mail.mac",
    "~/Library/Preferences/tr.dot.mail.mac.plist",
    "~/Library/Saved Application State/tr.dot.mail.mac.savedState",
  ]
end
