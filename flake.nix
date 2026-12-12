{
  description = "DAWO-Home";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.11";
  };

  outputs = { self, nixpkgs }: {
    nixosConfigurations.hp-probook-g6 =
      nixpkgs.lib.nixosSystem {
        system = "x86_64-linux";

        modules = [
	  ./hosts/hardware-configuration.nix
          ./hosts/hp-probook-g6.nix
        ];
      };
  };
}
