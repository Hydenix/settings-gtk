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

      # Only the tools you list are evaluated.
      toolToPackage = {
        pavucontrol = pkgs.pavucontrol;
        nwg-displays = pkgs.nwg-displays;
        nm-connection-editor = pkgs.networkmanagerapplet;
        nwg-look = pkgs.nwg-look;
        font-manager = pkgs.font-manager;
        kcmshell6 = pkgs.kdePackages.kde-cli-tools;
      };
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
        tools = lib.mkOption {
          type = lib.types.listOf (lib.types.enum (lib.attrNames toolToPackage));
          default = [
            "pavucontrol"
            "nwg-displays"
            "nm-connection-editor"
            "nwg-look"
            "font-manager"
            "kcmshell6"
          ];
          example = [
            "pavucontrol"
            "nwg-displays"
            "nm-connection-editor"
          ];
          description = ''
            Tools the settings app launches. It finds them through their .desktop files,
            so installing the package is all that is needed; entries whose tool is
            missing are shown as unavailable.
          '';
        };
      };

      config = lib.mkIf cfg.enable {
        home.packages = [ cfg.package ] ++ lib.unique (map (t: toolToPackage.${t}) cfg.tools);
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