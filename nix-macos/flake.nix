{
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs";
    unstable.url = "nixpkgs/nixos-unstable";
    devenv.url = "github:cachix/devenv/latest";

    nix-darwin = {
      url = "github:nix-darwin/nix-darwin/master";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    fenix = {
      url = "github:nix-community/fenix";
      inputs.nixpkgs.follows = "unstable";
    };
  };

  outputs =
    {
      self,
      nixpkgs,
      unstable,
      devenv,
      fenix,
      nix-darwin,
    }:
    {
      darwinConfigurations.mac = nix-darwin.lib.darwinSystem {
        modules = [
          {
            nixpkgs.hostPlatform = "aarch64-darwin";
            system.primaryUser = import ./username.nix;
            system.stateVersion = 6;

            # Determinate manages the Nix installation and configuration.
            nix.enable = false;

            homebrew = {
              enable = true;
              brews = [ "mas" ];
              casks = import ./casks.nix;
              onActivation = {
                autoUpdate = true;
                upgrade = true;
              };
            };
          }
        ];
      };

      packages."aarch64-darwin".default =
        let
          pkgs = nixpkgs.legacyPackages."aarch64-darwin";
          unstablePkgs = unstable.legacyPackages."aarch64-darwin";
        in
        pkgs.buildEnv {
          name = "home-packages";
          paths = import ./pkgs.nix { inherit pkgs; };
        };
    };

}
