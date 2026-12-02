cask "scp-commander" do
  version "0.7.0"
  sha256 "ccea95b7517dc682c99e63870066a551c436fc658cf87587cceaf212ca8d2382"

  url "https://scpcommanderrepo.blob.core.windows.net/updates/#{version}/scp-commander-#{version}-macos-universal.dmg",
      verified: "scpcommanderrepo.blob.core.windows.net/updates/"
  name "SCP Commander"
  desc "Two-pane file manager for SFTP, FTP, S3 and WebDAV servers"
  homepage "https://scpcommander.manto.net/"

  livecheck do
    url "https://scpcommanderrepo.blob.core.windows.net/updates/latest.json"
    strategy :json do |json|
      json["version"]
    end
  end

  auto_updates true
  depends_on macos: ">= :catalina"

  app "SCP Commander.app"
  binary "#{appdir}/SCP Commander.app/Contents/MacOS/scp-tauri", target: "scp-commander"

  zap trash: [
    "~/.config/scp-commander",
    "~/Library/Application Support/net.manto.scpcommander",
    "~/Library/Caches/net.manto.scpcommander",
    "~/Library/Logs/net.manto.scpcommander",
    "~/Library/WebKit/net.manto.scpcommander",
  ]
end
