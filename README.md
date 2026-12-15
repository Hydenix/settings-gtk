# hydenix-settings-gtk

An optional [hydenix](https://github.com/ClementBobin/hydenix) extension for
[HyDE-Project/settings-gtk](https://github.com/HyDE-Project/settings-gtk): HyDE settings app (GTK).

The upstream source is not copied here. It is downloaded at the revision pinned in
`.tack/pins.lock.json` and packaged by Nix. Upstream's own license applies to it.

Installs `hyde-settings` (GTK3 + PyGObject, wrapped) and the `settings.sh` entry for `hyde-shell settings`.

## Use

Nothing is enabled by default. Add the module to your Home Manager config and switch it on:

```nix
# flake.nix (tack: add `hydenix-settings-gtk` to your .tack/pins.toml)
inputs.hydenix-settings-gtk.url = "github:ClementBobin/hydenix-settings-gtk";

# home-manager
imports = [ inputs.hydenix-settings-gtk.homeModules.default ];
hydenix.extensions.settings-gtk.enable = true;
```

The package is also available as `packages.<system>.default` and `overlays.default`.

## Develop

```sh
nix build            # build into ./result
nix develop          # dev shell (or `direnv allow`)
tack update src      # move to upstream's newest commit, then commit the lock
```
