{
  config,
  lib,
  pkgs,
  ...
}:

{
  config = lib.mkIf (builtins.pathExists ../../../secrets/runner.token) {
    sops.secrets."runner.token" = {
      sopsFile = ../../../secrets/runner.token;
      format = "binary";
    };

    # The new module runs as a DynamicUser with no fixed User; I'm keeping the old static user
    systemd.services.forgejo-runner-nix.serviceConfig = {
      DynamicUser = lib.mkForce false;
      User = "gitea-runner";
      Group = "gitea-runner";
    };

    users.users.gitea-runner = {
      isSystemUser = true;
      group = "gitea-runner";
    };
    users.groups.gitea-runner = { };

    services.forgejo-runner = {
      package = pkgs.forgejo-runner;
      instances.nix = {
        enable = true;
        settings = {
          server.connections.default = {
            url = "https://git.zorse-ruffe.ts.net";
            uuid = "8ddbd3b9-f9f7-4405-bd65-0516dda4e006";
          };
          runner.labels = [ "nix:host" ];
        };
        secrets.server.connections.default.token_url = config.sops.secrets."runner.token".path;
        hostPackages = with pkgs; [
          bash
          coreutils
          curl
          diffutils
          gawk
          git
          gnused
          jq
          nix
          nodejs
          python3
          wget
        ];
      };
    };
  };
}
