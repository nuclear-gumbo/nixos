{
  config,
  lib,
  pkgs,
  modulesPath,
  inputs,
  ...
}:

{
  imports = [
    ./hardware-configuration.nix
    ./disko.nix
    ./kubes.nix
    ./charts/headlamp.nix
    ./charts/uptime.nix
    ./charts/newt.nix
    ./charts/grafana.nix
    ./charts/influxdb.nix
  ];

  sops.age.sshKeyPaths = [ "/etc/ssh/ssh_host_ed25519_key" ];

  users.users.gumbo = {
    isNormalUser = true;
    shell = pkgs.zsh;
    initialHashedPassword = "$y$j9T$6WQez3JEmNUSvN7RY5Hbj1$texbB5xn.QHl5SusOV/Iik.SRtzt1uuaXkq8SQcXHH4";
    extraGroups = [
      "wheel"
      "docker"
    ];
  };

  boot.loader.grub = {
    enable = true;
    efiSupport = true;
    efiInstallAsRemovable = true;
    device = "nodev";
  };

  networking.hostName = "k3s-s1";
  networking.firewall.backend = "iptables";

  server.baseline.enable = true;
  ssh.enable = true;
}
