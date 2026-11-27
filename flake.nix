{
  description = "catppuccin-mocha-flamingo-theme";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
  };

  outputs =
    {
      self,
      nixpkgs,
    }:

    let
      systems = [
        "x86_64-linux"
        "aarch64-linux"
        "aarch64-darwin"
        "x86_64-darwin"
      ];
      forAllSystems = nixpkgs.lib.genAttrs systems;
    in
    {
      packages = forAllSystems (
        system:
        let
          pkgs = nixpkgs.legacyPackages.${system};
        in
        {
          default = pkgs.callPackage ./theme.nix { };
        }
      );

      nixpkgs.overlays = [ 
      (final: prev: {
        catppuccin-mocha-flamingo-theme = final.callPackage ./theme.nix { };
      })
      ];

      #homeManagerModules.default = import ./nix/home-module.nix;
    };
}
