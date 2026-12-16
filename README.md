<p align="center">
  <img alt="header" src="https://shieldcn.dev/header/glow.svg?title=hydectl&amp;subtitle=command+line+tool+for+HyDE&amp;logo=https%3A%2F%2Fraw.githubusercontent.com%2FHydenix%2F.github%2Fmain%2Fimg%2Fhydenix-icon-snowflake-hex-dark.svg&amp;mode=dark" />
</p>

<p align="center">
  <a href="https://github.com/Hydenix/hydectl"><img alt="GitHub stars" src="https://shieldcn.dev/github/Hydenix/hydectl/stars.svg" /></a>
  <a href="https://github.com/Hydenix/hydectl/commits"><img alt="Last commit" src="https://shieldcn.dev/github/Hydenix/hydectl/last-commit.svg" /></a>
  <a href="https://github.com/Hydenix/hydectl/blob/HEAD/LICENSE"><img alt="License" src="https://shieldcn.dev/github/Hydenix/hydectl/license.svg" /></a>
  <a href="https://github.com/Hydenix/hydectl/actions/workflows/build.yml"><img alt="CI status" src="https://github.com/Hydenix/hydectl/actions/workflows/build.yml/badge.svg" /></a>
</p>

## Overview

Nix packaging of [HyDE-Project/hydectl](https://github.com/HyDE-Project/hydectl), the command-line tool for HyDE. The source is not copied here: it is downloaded at the revision pinned in `.tack/pins.lock.json`.

- 🛠️ HyDE core scripts as one command
- ❄️ Reproducible Go build
- 🧩 NixOS and Home Manager modules

## Usage

```sh
nix build github:Hydenix/hydectl   # try it, result appears in ./result
```

### With flakes (`flake.lock`)

No tack needed:

```nix
# flake.nix
{
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    hydectl.url = "github:Hydenix/hydectl";
  };

  outputs = { nixpkgs, ... }@inputs: {
    nixosConfigurations.myhost = nixpkgs.lib.nixosSystem {
      specialArgs = { inherit inputs; };
      modules = [ ./configuration.nix ];
    };
  };
}
```

```sh
nix flake lock            # records the version in flake.lock
nix flake update hydectl   # later: move to the newest commit
```

### With tack (`.tack/pins.toml`)

```toml
[inputs.hydectl]
url = "github:Hydenix/hydectl"
```

```sh
tack update hydectl
```

### Enable it

```nix
# configuration.nix (Home Manager: use hydectl.homeModules.default)
{ inputs, ... }:
{
  imports = [ inputs.hydectl.nixosModules.default ];
  programs.hydectl.enable = true;
}
```

## Outputs

| Output | Provides |
| --- | --- |
| `packages.<system>.default` | the package |
| `overlays.default` | build it with your own nixpkgs |
| `nixosModules.default`, `homeModules.default` | `programs.hydectl.enable` |

There are no flake inputs, so `follows` doesn't work on this repo. Use `overlays.default` to build with your own nixpkgs.

## Development

```sh
nix build              # build into ./result
nix develop            # dev shell (or `direnv allow`)
tack update src        # move to HyDE's newest commit, then commit the lock
```

## Contributing

1. Fork this repository.
2. Create a branch and make your change in your fork.
3. Open a pull request against this repository.

## License

The packaging in this repo is under GPL-3.0, see [LICENSE](./LICENSE). Upstream's own license applies to its source.

<p align="center">
  <a href="https://github.com/Hydenix/hydectl/graphs/contributors"><img alt="contributors" src="https://shieldcn.dev/contributors/Hydenix/hydectl.svg?mode=dark" /></a>
</p>
