let
  storage = {
    device = "/dev/disk/by-uuid/059a8a02-5b90-43e1-b85b-187c890c1f2d";
    fsType = "btrfs";
  };

  subvolume =
    name:
    storage
    // {
      options = [
        "subvol=${name}"
        "compress=zstd"
        "noatime"
      ];
    };
in
{
  boot.supportedFilesystems = [ "btrfs" ];

  fileSystems = {
    "/mnt/storage" = storage;
    "/mnt/games" = subvolume "games";
    "/mnt/media" = subvolume "media";
  };
}
