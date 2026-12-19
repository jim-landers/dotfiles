{ inputs, ... }:
{
  flake.modules.nixos.unstable-overlay =
    { ... }:
    {
      nixpkgs.overlays = [
        (_final: prev: {
          unstable = import inputs.nixpkgs {
            inherit (prev.stdenv.hostPlatform) system;
            config.allowUnfree = true;
          };
        })
      ];
    };
}
