{ pkgs, ... }:

{
  home.username = "mmakay";
  home.homeDirectory = "/home/mmakay";
  home.stateVersion = "24.11";

  programs.home-manager.enable = true;

  home.packages = with pkgs; [
    # Browsing and productivity
    brave
    calibre
    chatgpt
    libreoffice
    obsidian

    # Media and graphics
    gimp
    mpv
    spotify
    yt-dlp

    # Development
    claude-code
    code-cursor
    docker
    docker-compose
    github-copilot-intellij-agent
    intellij-idea
    neovim

    # Storage and networking
    btrfs-progs
    haguichi
    qbittorrent
    unrar

    # Gaming
    lutris
    protonup-qt
    r2modman
    wineWow64Packages.stable
    wowup-cf
    (pkgs.callPackage ./packages/spoken-manager.nix { })
  ];

  programs.bash.shellAliases = {
    rebuild = "sudo nixos-rebuild switch --flake ~/nixos-config#nixos";
  };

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
