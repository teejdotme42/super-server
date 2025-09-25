{
  users.users."teej" = {
    isNormalUser = true;
    initialHashedPassword = "$y$j9T$fRcwl7T3qD3OGV5aBqwCn/$BT624VPHspDL3K/2D.QX8gz136uOi52geSis6C1CBx1";
    openssh.authorizedKeys.keys = [
      "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIP7OCU/3GoTtheYqatu/awADZ7P8z+GAY2quMob1d2Zn"
    ];
    extraGroups = ["wheel" "lxc-user" "git"];
  };

  nix.settings.trusted-users = ["root" "teej"];
}
