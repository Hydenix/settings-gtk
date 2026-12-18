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

      # Every tool is always installed.
      toolPackages = with pkgs; [
        pavucontrol
        nwg-displays
        networkmanagerapplet # provides nm-connection-editor
        nwg-look
        font-manager
        kdePackages.systemsettings
        kdePackages.kcmutils
        kdePackages.kde-cli-tools # provides kcmshell6
        kdePackages.plasma-firewall
        kdePackages.sddm-kcm
        kdePackages.kmag
        squeekboard
        antimicrox
        simple-scan
        gnome-disk-utility
        xfce4-power-manager
        waybar
        kdePackages.qt6ct
        libsForQt5.qt5ct
      ];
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
        home.packages = [ cfg.package ] ++ lib.unique toolPackages;
        # `hyde-shell settings` looks for the script in ~/.local/lib/hyde.
        home.file.".local/lib/hyde/settings.sh".source = "${cfg.package}/lib/hyde/settings.sh";
        home.file.".local/lib/hyde/settings.py".source = "${cfg.package}/lib/hyde/settings.py";
      };
    };
in
{
  flake = {
    modules.homeManager.settings-gtk = module;
  };
}