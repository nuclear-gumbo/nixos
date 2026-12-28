{ lib, ... }:
{
  systemd.tmpfiles.rules = [ "d /var/lib/audiobookshelf/{config,metadata} 0700 gumbo gumbo -" ];

  home-manager.users.gumbo = { ... }: {
    home.stateVersion = "25.05";

    services.podman = {
      enable = true;
      containers.audiobookshelf = {
        image = "ghcr.io/advplyr/audiobookshelf:3.0.1@sha256:75bb72d40f0bc36791f24c3a1aef95cd4ddab3e1e39ad5eab9ea4fca91a9ef69";
        autoStart = true;
        ports = [ "127.0.0.1:13378:13378" ];
        environment = {
          PORT = 13378;
        };
        volumes = [
          "/srv/media/audiobooks:/audiobooks:Z"
          "/srv/media/books:/books:Z"
          "/srv/media/podcasts:/podcasts:Z"
          "/var/lib/audiobookshelf/config:/config:Z"
          "/var/lib/audiobookshelf/metadata:/metadata:Z"
        ];
        extraConfig = {
          Container = {
            DropCapability = "ALL";
            NoNewPrivileges = true;
          };
          Service = {
            Restart = "on-failure";
            TimeoutStartSec = 900;
          };
        };
      };
    };
  };
}
