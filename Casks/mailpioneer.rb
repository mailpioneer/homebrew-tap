cask "mailpioneer" do
  version "2.1.69"
  sha256 "438a248597cbdcd08680c476951fe090a9bd3e32ae2ca9f32dd67c59086cad3e"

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
