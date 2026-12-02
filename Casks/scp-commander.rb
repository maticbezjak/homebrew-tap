cask "scp-commander" do
  version "1.0.0"
  sha256 "9b6568921804781cca371d3e2ac2cbdaa227d0e1b7e3fbadb58b5b4139daa498"

  url "https://scpcommanderrepo.blob.core.windows.net/updates/#{version}/scp-commander-#{version}-macos-universal.dmg"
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
