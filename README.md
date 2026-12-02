# Homebrew tap for SCP Commander

```sh
brew install --cask maticbezjak/tap/scp-commander
```

[SCP Commander](https://scpcommander.manto.net) is a two-pane file manager for
SFTP, FTP, S3 and WebDAV servers. The cask also puts the `scp-commander`
command line on your PATH (`scp-commander sync ./www web-01:/var/www`).

The app updates itself; `brew upgrade --cask scp-commander` works too. A
workflow here picks up each new release by itself.
