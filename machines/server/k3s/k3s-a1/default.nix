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
    "${modulesPath}/profiles/qemu-guest.nix"
    ./hardware-configuration.nix
    ./kubes.nix
    ./disko.nix
    ../../../../modules/k3s-agent.nix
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

  boot.loader.grub.enable = true;

  networking.hostName = "k3s-a1";

  server.baseline.enable = true;

  environment.systemPackages = with pkgs; [
    vim
  ];

  ssh.enable = true;
}
