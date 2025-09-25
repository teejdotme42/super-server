# This is a disko configuration that supports an arbitrary number of disks while maintaining
# the same RAID functionality as the static configuration. The disks are configured directly
# with BTRFS RAID1c3 for data redundancy, without LUKS encryption.
let
  # List of disk IDs to be included in the array
  diskIds = [
    "wwn-0x5000cca273db4ec9"
    "wwn-0x5000cca273dab2c6"
    "wwn-0x5000cca26be27185"
    "wwn-0x5000cca27ec99c92"
    "wwn-0x5000cca251f3d64f"
  ];

  # Create a mapping of disk names (space1, space2, etc.) to their device paths
  indexedDisks = builtins.listToAttrs (
    builtins.genList (i: {
      name = "space" + toString (i + 1);
      value = "/dev/disk/by-id/" + builtins.elemAt diskIds i;
    }) (builtins.length diskIds)
  );

  # Helper function to convert number to string
  toString' = x:
    if builtins.isInt x
    then toString x
    else x;
in {
  disko.devices = {
    disk =
      builtins.mapAttrs (name: device: {
        type = "disk";
        device = device;
        content = {
          type = "gpt";
          partitions = {
            "${toString' name}_btrfs" = {
              size = "100%";
              content =
                if name == ("space" + toString (builtins.length diskIds))
                then {
                  type = "btrfs";
                  extraArgs =
                    [
                      "-d"
                      "raid1c3"
                    ]
                    ++ builtins.attrValues indexedDisks;
                  mountpoint = "/space";
                  mountOptions = [
                    "rw"
                    "relatime"
                  ];
                }
                else null;
            };
          };
        };
      })
      indexedDisks;
  };
}
