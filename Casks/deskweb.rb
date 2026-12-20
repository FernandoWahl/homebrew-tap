cask "deskweb" do
  version "0.31.4"
  sha256 "3e43ac26bba3bb64ac5407f4d047af0f1de6ef24d426ae953449eca5e951f21e"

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
