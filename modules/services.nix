{
  virtualisation.docker = {
    enable = true;
    enableOnBoot = true;
  };

  services = {
    flatpak.enable = true;
    logmein-hamachi.enable = true;
    tailscale.enable = true;

    jellyfin = {
      enable = true;
      openFirewall = true;
    };
  };

  users.users.jellyfin.extraGroups = [
    "users"
    "render"
    "video"
  ];

  # Additional ports beyond those opened by the service modules.
  networking.firewall = {
    allowedTCPPorts = [
      32400
      3005
      8324
      32469
      8080
      8384
      22000
    ];
    allowedUDPPorts = [
      1900
      5353
      32410
      32412
      32413
      32414
      21027
      22000
    ];
  };
}
