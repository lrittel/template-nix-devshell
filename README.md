# Template for a Nix devshell based on a Nix flake and direnv

A small template to quickly create a devshell to install project-specific
packages.

Usage:

```bash
# Without Nix
copier copy --trust "https://github.com/lrittel/template-nix-devshell.git" <destination>

# With Nix
nix run "github:lrittel/template-nix-devshell" -- copy --trust <destination>
```
