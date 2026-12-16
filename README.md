<p align="center">
  <img alt="header" src="https://shieldcn.dev/header/glow.svg?title=settings-gtk&amp;subtitle=HyDE+settings+app&amp;logo=https%3A%2F%2Fraw.githubusercontent.com%2FHydenix%2F.github%2Fmain%2Fimg%2Fhydenix-icon-snowflake-hex-dark.svg&amp;mode=dark" />
</p>

<p align="center">
  <a href="https://github.com/Hydenix/settings-gtk"><img alt="GitHub stars" src="https://shieldcn.dev/github/Hydenix/settings-gtk/stars.svg" /></a>
  <a href="https://github.com/Hydenix/settings-gtk/commits"><img alt="Last commit" src="https://shieldcn.dev/github/Hydenix/settings-gtk/last-commit.svg" /></a>
  <a href="https://github.com/Hydenix/settings-gtk/actions/workflows/check.yml"><img alt="CI status" src="https://github.com/Hydenix/settings-gtk/actions/workflows/check.yml/badge.svg" /></a>
</p>

## Overview

An optional [hydenix](https://github.com/Hydenix/shell) extension for [HyDE-Project/settings-gtk](https://github.com/HyDE-Project/settings-gtk). It installs `hyde-settings`, a GTK app for system tools and appearance.

- ⚙️ Adds the `hyde-shell settings` entry
- 🧰 Installs the tools the app launches
- 🔌 Off until you enable it

## Usage

Nothing is enabled by default.

### With flakes (`flake.lock`)

No tack needed. Add the input to your `flake.nix`:

```nix
inputs = {
  hydenix.url = "github:Hydenix/shell";
  settings-gtk.url = "github:Hydenix/settings-gtk";
};
```

```sh
nix flake lock            # records the version in flake.lock
nix flake update settings-gtk   # later: move to the newest commit
```

### With tack (`.tack/pins.toml`)

```toml
[inputs.settings-gtk]
url = "github:Hydenix/settings-gtk"
```

```sh
tack update settings-gtk
```

### Enable it

In your Home Manager config:

```nix
{ inputs, ... }:
{
  imports = [ inputs.hydenix-settings-gtk.homeModules.default ];
  hydenix.extensions.settings-gtk.enable = true;
}
```

Your module needs `inputs` passed in through `home-manager.extraSpecialArgs = { inherit inputs; };`, which the hydenix template already does.

## Options

All options live under `hydenix.extensions.settings-gtk`.

| Option | Default | Description |
| --- | --- | --- |
| `enable` | `false` | Turn the extension on |
| `package` | this flake's package | Package to install from |

The package is also available as `packages.<system>.default` and `overlays.default`.

## Development

```sh
nix build            # build into ./result
nix develop          # dev shell (or `direnv allow`)
tack update src      # move to upstream's newest commit, then commit the lock
```

## License

The upstream source is not copied here. It is downloaded at the revision pinned in `.tack/pins.lock.json` and packaged by Nix. Upstream's own license applies to it.

## Contributing

1. Fork this repository.
2. Create a branch and make your change in your fork.
3. Open a pull request against this repository.

<p align="center">
  <a href="https://github.com/Hydenix/settings-gtk/graphs/contributors"><img alt="contributors" src="https://shieldcn.dev/contributors/Hydenix/settings-gtk.svg?mode=dark" /></a>
</p>
