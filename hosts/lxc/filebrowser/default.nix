{
  imports = [
    ../../../modules/baseline.lxc.nix
    ./containers
    ./tailscale.nix
  ];

  networking.hostName = "filebrowser";

  server.cache.enable = true;
}
