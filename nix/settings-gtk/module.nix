{ self, ... }:
let
  module =
    {
      config,
      lib,
      pkgs,
      ...
    }:
    let
      cfg = config.hydenix.extensions.settings-gtk;
      allowUnfree = pkgs.config.allowUnfree or false;
    in
    {
      options.hydenix.extensions.settings-gtk = {
        enable = lib.mkEnableOption "HyDE settings app (GTK)";
        package = lib.mkOption {
          type = lib.types.package;
          default = self.packages.${pkgs.stdenv.hostPlatform.system}.default;
          defaultText = lib.literalExpression "hydenix-settings-gtk.packages.\${system}.default";
          description = "The package to install from.";
        };
      };

      config = lib.mkIf cfg.enable {
        home.packages = [ cfg.package ];
        # `hyde-shell settings` looks for the script in ~/.local/lib/hyde.
        home.file.".local/lib/hyde/settings.sh".source = "${cfg.package}/lib/hyde/settings.sh";
        home.file.".local/lib/hyde/settings.py".source = "${cfg.package}/lib/hyde/settings.py";
      };
    };
in
{
  flake = {
    modules.homeManager.settings-gtk = module;
    homeModules.default = module;
  };
}
