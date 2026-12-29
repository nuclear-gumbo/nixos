{ config, lib, ... }:
let
  tailscale = lib.getExe config.services.tailscale.package;
in
{
  # trying taildrive against webdav through pangolin
  systemd.services.tailscale-drive-shares = {
    description = "Share files over Taildrive";
    after = [ "tailscaled.service" ];
    requires = [ "tailscaled.service" ];
    wantedBy = [ "multi-user.target" ];
    serviceConfig = {
      Type = "oneshot";
      RemainAfterExit = true;
      Restart = "on-failure";
      RestartSec = 30;
      User = "gumbo";
      ExecStart = [
        "${tailscale} drive share home /var/lib/filebrowser/data/files"
        "${tailscale} drive share media /srv/media"
        "${tailscale} drive share scratch_2 /srv/scratch_2"
      ];
    };
  };
}
