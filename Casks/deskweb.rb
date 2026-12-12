cask "deskweb" do
  version "0.14.1"
  sha256 "b8a879d444826086a70f56315493e0dbe6372ad5fbe2f31ac87806cb143d0aed"

  url "https://github.com/FernandoWahl/deskweb/releases/download/v#{version}/DeskWeb-#{version}.dmg"
  name "DeskWeb"
  desc "Web page as the desktop wallpaper, with widgets"
  homepage "https://github.com/FernandoWahl/deskweb"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :ventura"

  app "DeskWeb.app"

  # O app é assinado só localmente (sem notarização): tira a quarentena
  # para não precisar do "Abrir Mesmo Assim" em Privacidade e Segurança.
  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/DeskWeb.app"]
  end

  uninstall quit: "me.fwahl.deskweb"

  zap trash: [
    "~/Library/Application Support/DeskWeb",
    "~/Library/Caches/me.fwahl.deskweb",
    "~/Library/HTTPStorages/me.fwahl.deskweb",
    "~/Library/Preferences/me.fwahl.deskweb.plist",
    "~/Library/WebKit/me.fwahl.deskweb",
  ]
end
