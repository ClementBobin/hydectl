{ self, inputs, ... }:
{
  flake = {
    # `homeModules.default` brings in the module; it is still off until enabled.
    homeModules = {
      default = self.modules.homeManager.hydectl;
      hydectl = self.modules.homeManager.hydectl;
    };

    # Use it as `package = pkgs.hydectl` once the overlay is applied.
    overlays.default = final: _prev: {
      hydectl = final.callPackage ./hydectl/_package.nix { src = inputs.src-hydectl; };
    };
  };
}