{ pkgs, ... }:

{
  services.desktopManager.plasma6.enable = true;
  environment.plasma6.excludePackages = [ pkgs.kdePackages.discover ];

  environment.systemPackages = with pkgs.kdePackages; [
    dolphin
    konsole
    kcalc
  ];
}
