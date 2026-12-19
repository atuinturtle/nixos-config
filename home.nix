{ config, pkgs, ... }:

let
  curseforge = pkgs.callPackage (
    { lib, appimageTools, fetchurl }:

    let
      pname = "curseforge";
      version = "1.341.0-45244";
      src = fetchurl {
        url = "https://curseforge.overwolf.com/downloads/curseforge-latest-linux.AppImage";
        hash = "sha256-iYfGsOB3AY+8DWA88r1py60K2Z/dv8dI1QUY49JfGkI=";
      };
      appimageContents = appimageTools.extract { inherit pname version src; };
    in
    appimageTools.wrapType2 {
      inherit pname version src;

      extraInstallCommands = ''
        install -Dm644 ${appimageContents}/curseforge.desktop \
          $out/share/applications/curseforge.desktop
        substituteInPlace $out/share/applications/curseforge.desktop \
          --replace-fail 'Exec=AppRun' 'Exec=curseforge'
        cp -r ${appimageContents}/usr/share/icons $out/share/
      '';

      meta = {
        description = "Install and update World of Warcraft addons and Minecraft mods";
        homepage = "https://www.curseforge.com/";
        license = lib.licenses.unfree;
        platforms = [ "x86_64-linux" ];
        mainProgram = "curseforge";
      };
    }
  ) { };

  spoken-manager = pkgs.callPackage (
    { lib, appimageTools, fetchurl }:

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
  ) { };
in
{
  # Home Manager needs a bit of information about you and the paths it should manage.
  home.username = "mmakay";
  home.homeDirectory = "/home/mmakay";

  # This value determines the Home Manager release that your configuration is
  # compatible with. This helps avoid breakage when a new Home Manager release
  # introduces backwards incompatible changes.
  home.stateVersion = "24.11";

  # Let Home Manager install and manage itself.
  programs.home-manager.enable = true;

  # Packages to install
  home.packages = with pkgs; [
    spotify
    obsidian
    code-cursor
    brave
    mpv
    docker
    docker-compose
    btrfs-progs
    qbittorrent
    wineWow64Packages.stable
    yt-dlp
    calibre
    neovim
    jetbrains.idea
    github-copilot-intellij-agent
    protonup-qt
    gimp
    libreoffice
    unrar
    r2modman
    claude-code
    chatgpt
    haguichi
    lutris
    curseforge
    spoken-manager
  ];

  # In your home.nix
  programs.bash.shellAliases = {
    rebuild = "sudo nixos-rebuild switch --flake ~/nixos-config#nixos";
  };

  # Git configuration
  programs.git = {
    enable = true;
    signing.format = null;
    settings = {
      user.name = "Mátyás Makay";
      user.email = "mmakay94@gmail.com";
      init.defaultBranch = "main";
      pull.rebase = false;
      color.ui = true;
      alias = {
        co = "checkout";
        ci = "commit";
        st = "status";
        br = "branch";
        hist = "log --pretty=format:'%h %ad | %s%d [%an]' --graph --date=short";
      };
    };

    # Optional: Configure Git ignores globally
    ignores = [ 
      ".DS_Store" 
      "*.swp" 
      ".env" 
      "node_modules"
      ".vscode/"
      ".idea/"
    ];
  };
}
