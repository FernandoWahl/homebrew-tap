cask "deskweb" do
  version "0.31.3"
  sha256 "9aa80cf1fcede72a3e923abafcbeba8937e9435f501eaece001b7ce6c331400c"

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
