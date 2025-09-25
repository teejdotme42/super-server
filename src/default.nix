{lib, ...}: {
  system.stateVersion = "25.05";
  networking.hostName = "super-server";
  networking.nameservers = ["1.1.1.1" "8.8.8.8"];

  imports = [
    ./hardware
    ./user.nix
  ];

  boot.loader.systemd-boot.enable = true;

  boot.initrd = {
    availableKernelModules = ["r8169"];
  };

  networking.firewall.enable = true;
  networking.firewall.allowPing = true;

  networking.firewall.allowedTCPPorts = [
    22
  ];

  services.openssh = {
    enable = true;
    ports = [22];
    settings = {
      PasswordAuthentication = false;
    };
  };

  time.timeZone = "UTC";

  nix.settings.experimental-features = ["nix-command" "flakes"];

  nix.gc = {
    automatic = true;
    randomizedDelaySec = "14m";
    options = "--delete-older-than 10d";
  };
}
