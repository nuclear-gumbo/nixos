{
  config,
  lib,
  pkgs,
  inputs,
  modulesPath,
  ...
}:

{
  imports = [
    "${modulesPath}/profiles/qemu-guest.nix"
    ./hardware-configuration.nix
    ./disko.nix
    ./backup.nix
    ./containers
  ];

  boot.loader.grub.enable = true;

  boot.kernelModules = [
    "wireguard"
    "tun"
  ];

  users.users.gumbo = {
    isNormalUser = true;
    shell = pkgs.zsh;
    initialHashedPassword = "$y$j9T$6WQez3JEmNUSvN7RY5Hbj1$texbB5xn.QHl5SusOV/Iik.SRtzt1uuaXkq8SQcXHH4";
    extraGroups = [
      "wheel"
    ];
  };

  sops.age.sshKeyPaths = [ "/etc/ssh/ssh_host_ed25519_key" ];

  networking.hostName = "pangolin";

  server = {
    baseline.enable = true;
    cd.enable = true;
    kernelReboot.enable = true;
    ntp.enable = true;
  };
  ssh = {
    enable = true;
    port = 420;
  };
}
