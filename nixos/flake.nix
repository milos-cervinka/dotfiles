{
  description = "My NixOS configuration";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.11";

    helium-flake.url =
      "github:oxcl/nix-flake-helium-browser";

    helium-flake.inputs.nixpkgs.follows = "nixpkgs";
  };

  outputs = { self, nixpkgs, helium-flake, ... }: {
    nixosConfigurations.nixos =
      nixpkgs.lib.nixosSystem {
        system = "x86_64-linux";

        modules = [
          ./configuration.nix

          helium-flake.nixosModules.default

          {
            programs.helium.enable = true;
          }
        ];
      };
  };
}
