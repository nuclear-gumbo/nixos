{
  pkgs,
  modulesPath,
  ...
}:

{
  imports = [
    "${modulesPath}/profiles/qemu-guest.nix"
    ./hardware-configuration.nix
    ./disko.nix
    ./backup.nix
    ./tailscale.nix
    ./containers
  ];

  boot.loader.grub.enable = true;

  users.users.gumbo = {
    isNormalUser = true;
    shell = pkgs.zsh;
    initialHashedPassword = "$y$j9T$6WQez3JEmNUSvN7RY5Hbj1$texbB5xn.QHl5SusOV/Iik.SRtzt1uuaXkq8SQcXHH4";
    extraGroups = [
      "wheel"
    ];
  };

  sops.age.sshKeyPaths = [ "/etc/ssh/ssh_host_ed25519_key" ];

  networking.hostName = "git";

  # comin picks the flake output by hostname, which no longer matches
  services.comin.hostname = "srv-n3";

  systemd.targets.network-online.wantedBy = [ "multi-user.target" ];

  server = {
    baseline.enable = true;
    cd.enable = true;
    kernelReboot.enable = true;
  };
  ssh = {
    enable = true;
    port = 42069;
  };
}
