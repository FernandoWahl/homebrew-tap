cask "deskweb" do
  version "0.27.0"
  sha256 "b6be88cfe03bdb2b5464615b4b1859fa0f7108bbe00238880816e2eaf28c9b0b"

  url "https://github.com/FernandoWahl/deskweb/releases/download/v#{version}/DeskWeb-#{version}.dmg"
  name "DeskWeb"
  desc "Web page as the desktop wallpaper, with widgets"
  homepage "https://github.com/FernandoWahl/deskweb"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :ventura

  app "DeskWeb.app"

  # O app é assinado só localmente (sem notarização): tira a quarentena antes de
  # mover para Aplicativos, para não precisar do "Abrir Mesmo Assim".
  preflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "DeskWeb.app"], chdir: "."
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
