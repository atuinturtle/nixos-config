{
  lib,
  appimageTools,
  fetchurl,
}:

let
  pname = "spoken-manager";
  version = "0.2.5";
  src = fetchurl {
    url = "https://github.com/rusty-key/spoken-wow/releases/download/manager/v${version}/Spoken-Manager-${version}-linux.AppImage";
    hash = "sha256-uMyMGa2wSwXdqy2/NYhYOGjODfvyBmppd/hYYx/oxWQ=";
  };
  appimageContents = appimageTools.extract { inherit pname version src; };
in
appimageTools.wrapType2 {
  inherit pname version src;

  extraInstallCommands = ''
    install -Dm644 ${appimageContents}/spoken-manager.desktop \
      $out/share/applications/spoken-manager.desktop
    substituteInPlace $out/share/applications/spoken-manager.desktop \
      --replace-fail 'Exec=AppRun' 'Exec=spoken-manager'
    cp -r ${appimageContents}/usr/share/icons $out/share/
  '';

  meta = {
    description = "Install and update Spoken and its World of Warcraft voice packs";
    homepage = "https://spoken.quest/";
    license = lib.licenses.mit;
    platforms = [ "x86_64-linux" ];
    mainProgram = "spoken-manager";
  };
}
