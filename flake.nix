{
  description = "Nixos config flake";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";

     hyprland.url = "github:hyprwm/Hyprland/v0.57.1";

    home-manager = {
      url = "github:nix-community/home-manager/master";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = { self, nixpkgs, ... }@inputs:
    let
      system = "x86_64-linux";      
      pkgs = nixpkgs.legacyPackages.${system};
    in
    {
      nixosConfigurations = {
        laptop  = nixpkgs.lib.nixosSystem {
          specialArgs = {inherit inputs;};
          modules = [
            ./hosts/laptop/configuration.nix
        inputs.home-manager.nixosModules.default

          ];
        };

        pc  = nixpkgs.lib.nixosSystem {
          specialArgs = {inherit inputs;};
          modules = [
            ./hosts/pc/configuration.nix
        inputs.home-manager.nixosModules.default

          ];
        };
      };
  };
    # use "nixos", or your hostname as the name of the configuration
    # it's a better practice than "default" shown in the video
    # nixosConfigurations.nixos = nixpkgs.lib.nixosSystem {
      # system = "x86_64-linux";
      # specialArgs = {inherit inputs;};

      # modules = [
      #   ./configuration.nix
      #   inputs.home-manager.nixosModules.default
}
