{ self, inputs, ... }:
{
  flake = {
    # `homeModules.default` brings in the module; it is still off until enabled.
    homeModules = {
      default = self.modules.homeManager.settings-gtk;
      settings-gtk = self.modules.homeManager.settings-gtk;
    };

    # Use it as `package = pkgs.settings-gtk` once the overlay is applied.
    overlays.default = final: _prev: {
      settings-gtk = final.callPackage ./settings-gtk/_package.nix { src = inputs.src-settings-gtk; };
    };
  };
}