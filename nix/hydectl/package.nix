{ inputs, ... }:
let
  build = pkgs: pkgs.callPackage ./_package.nix { inherit (inputs) src; };
in
{
  perSystem =
    { pkgs, self', ... }:
    {
      packages = {
        hydectl = build pkgs;
        default = self'.packages.hydectl;
      };
      checks.hydectl = self'.packages.hydectl;
    };

  # For consumers that want hydectl built with their own nixpkgs.
  flake.overlays.default = final: _prev: { hydectl = build final; };
}
