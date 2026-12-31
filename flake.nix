{
  description = "The whole kit n kaboodle";

  inputs = {
    nixpkgs-unstable.url = "github:nixos/nixpkgs/nixos-unstable";
    nixpkgs-stable.url = "github:nixos/nixpkgs/nixos-26.11";

    home-managerS = {
      url = "github:nix-community/home-manager/release-26.11";
      inputs.nixpkgs.follows = "nixpkgs-stable";
    };

    sops-nix = {
      url = "github:Mic92/sops-nix";
      inputs.nixpkgs.follows = "nixpkgs-stable";
    };

    lanzaboote = {
      url = "github:nix-community/lanzaboote";
      inputs.nixpkgs.follows = "nixpkgs-stable";
    };

    disko.url = "github:nix-community/disko";
    disko.inputs.nixpkgs.follows = "nixpkgs-stable";

    comin.url = "github:nlewo/comin";
    comin.inputs.nixpkgs.follows = "nixpkgs-stable";

    second-brain.url = "github:nuclear-gumbo/second-brain";
    second-brain.inputs.nixpkgs.follows = "nixpkgs-stable";

    wiki.url = "git+https://git.zorse-ruffe.ts.net/sensei/wiki";
    wiki.inputs.nixpkgs.follows = "nixpkgs-stable";
  };

  outputs =
    {
      self,
      nixpkgs-unstable,
      nixpkgs-stable,
      home-managerS,
      sops-nix,
      disko,
      ...
    }@inputs:
    let
      system = "x86_64-linux";
      libS = nixpkgs-stable.lib;

      # servers on stable, import defaults (ssh, baseline, etc)
      mkServer =
        { deviceModule }:
        libS.nixosSystem {
          inherit system;
          specialArgs = { inherit inputs; };
          modules = [
            ./modules/ntfy.nix
            deviceModule
            disko.nixosModules.disko
            sops-nix.nixosModules.default
            ./modules/baseline.server.nix
            ./modules/ssh.nix
            ./modules/svc.nix
            ./modules/cd.nix
            ./modules/cache.nix
            ./modules/reboot.nix
            ./modules/dns.nix
            ./modules/killswitch.nix
            ./modules/ban.nix
            ./modules/ntp.nix
            home-managerS.nixosModules.home-manager
            {
              home-manager = {
                useGlobalPkgs = true;
                useUserPackages = true;
                backupFileExtension = "bak";
                extraSpecialArgs = { inherit inputs; };
                sharedModules = [
                  (
                    { osConfig, ... }:
                    {
                      _module.args.hostName = osConfig.networking.hostName;
                    }
                  )
                ];
                users.gumbo.imports = [
                  ./home/server.nix
                  ./home/zsh.nix
                ];
              };
            }
          ];
        };
    in
    {
      formatter.${system} = nixpkgs-unstable.legacyPackages.${system}.nixfmt-tree;

      nixosConfigurations = {
        srv-n1 = mkServer {
          deviceModule = ./machines/server/srv-n1/default.nix;
        };

        srv-n2 = mkServer {
          deviceModule = ./machines/server/srv-n2/default.nix;
        };

        srv-n3 = mkServer {
          deviceModule = ./machines/server/srv-n3/default.nix;
        };

        pangolin = mkServer {
          deviceModule = ./machines/server/pangolin/default.nix;
        };

        # k3s-a1 = mkServer {
        #   deviceModule = ./machines/server/k3s/k3s-a1/default.nix;
        # };

        # k3s-a2 = mkServer {
        #   deviceModule = ./machines/server/k3s/k3s-a2/default.nix;
        # };

        # k3s-a3 = mkServer {
        #   deviceModule = ./machines/server/k3s/k3s-a3/default.nix;
        # };

        # k3s-a4 = mkServer {
        #   deviceModule = ./machines/server/k3s/k3s-a4/default.nix;
        # };

        # k3s-s1 = mkServer {
        #   deviceModule = ./machines/server/k3s/k3s-s1/default.nix;
        # };

        jellyfin = mkServer {
          deviceModule = ./machines/lxc/jellyfin/default.nix;
        };

        runner = mkServer {
          deviceModule = ./machines/lxc/runner/default.nix;
        };

        second-brain = mkServer {
          deviceModule = ./machines/lxc/second-brain/default.nix;
        };

        mongoose = mkServer {
          deviceModule = ./machines/lxc/mongoose/default.nix;
        };

        filebrowser = mkServer {
          deviceModule = ./machines/lxc/filebrowser/default.nix;
        };
      };
    };
}
