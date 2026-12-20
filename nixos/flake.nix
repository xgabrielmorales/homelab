{
  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs?ref=nixos-unstable";
    sops-nix = {
      url = "github:Mic92/sops-nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };
  outputs =
    {
      self,
      nixpkgs,
      sops-nix,
    }:
    let
      mkWorker =
        hostName:
        nixpkgs.lib.nixosSystem {
          specialArgs = {
            mainUser = "xgm-hw";
            inherit hostName;
          };
          modules = [
            ./hosts/worker/default.nix
            ./hosts/worker/${hostName}/default.nix
            sops-nix.nixosModules.sops
          ];
        };
    in
    {
      nixosConfigurations.xgm-homelab-manager = nixpkgs.lib.nixosSystem {
        specialArgs = {
          mainUser = "xgm-hm";
          hostName = "xgm-hm";
        };
        modules = [
          ./hosts/manager/default.nix
          sops-nix.nixosModules.sops
        ];
      };
      nixosConfigurations.xgm-hw1 = mkWorker "xgm-hw1";
    };
}
