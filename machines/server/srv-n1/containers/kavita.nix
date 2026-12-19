{
  home-manager.users.kavita = { ... }: {
    home.stateVersion = "25.05";

    services.podman = {
      enable = true;
      containers.kavita = {
        image = "docker.io/jvmilazz0/kavita:0.9.2.0@sha256:699638256eaf484bb634deb9a68dbf93b9aeb77562bfe2f90c9b57dbdfff2571";
        autoStart = true;
        ports = [ "127.0.0.1:5000:5000" ];
        volumes = [
          "/var/lib/kavita/config:/kavita/config:Z"
          "/mnt/manga:/library:ro"
        ];
        environment = {
          TZ = "Etc/UTC";
        };
        extraConfig = {
          Container = {
            DropCapability = "ALL";
            NoNewPrivileges = true;
          };
          Service.Restart = "always";
        };
      };
    };
  };
}
