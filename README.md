# initial nixos install

`nixos-anywhere --flake .#machine --target-host root@10.1.1.30`

# update nixos

`nixos-rebuild switch --flake .#machine --target-host root@10.1.1.30 --build-host 10.1.1.30`