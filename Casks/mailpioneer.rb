cask "mailpioneer" do
  version "2.1.57"
  sha256 "2033ac33026862150f9eec0fcff993a78d1df3c0b0c59734916089051e38ab89"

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
