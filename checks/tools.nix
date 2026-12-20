# nix-space's style tools (nxs-treefmt as treefmt, nxs-lint as lint),
# built from the very nix-space and nixpkgs that pete/flake.lock pins:
# the same build the homes' pre-commit hook runs, so the hook and CI
# can't disagree, and there is no second lock to keep in step.
#
# A plain Nix file, not a flake: evaluating pete/flake.nix makes Nix
# fetch every input that has a `follows` (Hyprland's plugins,
# home-manager, ...) just to check the lock. This fetches only the two
# sources the tools need, each by its locked hash.
let
  lock = builtins.fromJSON (builtins.readFile ../pete/flake.lock);
  rootInputs = lock.nodes.${lock.root}.inputs;

  # source <input>: the source of one of pete/flake.nix's inputs, exactly
  # as the lock pins it. A tarball (nixpkgs, from FlakeHub) goes through
  # fetchTarball with its hash, which uses the copy already in the store
  # when there is one; fetchTree would download it again to check it.
  source =
    input:
    let
      locked = lock.nodes.${rootInputs.${input}}.locked;
    in
    if locked.type == "tarball" then
      builtins.fetchTarball {
        inherit (locked) url;
        sha256 = locked.narHash;
      }
    else
      builtins.fetchTree locked;

  # No config or overlays from this machine: the same packages anywhere.
  pkgs = import (source "nixpkgs") {
    system = builtins.currentSystem;
    config = { };
    overlays = [ ];
  };

  tools = import "${source "nix-space"}/packages/cross-platform" { inherit pkgs; };
in
{
  treefmt = tools.nxs-treefmt;
  lint = tools.nxs-lint;
}
