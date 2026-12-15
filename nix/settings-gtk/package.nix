{ inputs, ... }:
let
  build = pkgs: pkgs.callPackage ./_package.nix { inherit (inputs) src; };
in
{
  perSystem =
    { pkgs, self', ... }:
    {
      packages = {
        settings-gtk = build pkgs;
        default = self'.packages.settings-gtk;
      };
      checks.settings-gtk = self'.packages.settings-gtk;
    };

  # For consumers that want it built with their own nixpkgs.
  flake.overlays.default = final: _prev: { settings-gtk = build final; };
}
