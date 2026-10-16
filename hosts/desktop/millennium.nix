# hosts/desktop/millennium.nix
{ config, pkgs, inputs, ... }:

let
  # Pull the compiled package directly from Millennium's Flake outputs.
  # This uses Millennium's locked, working Rust dependencies rather than yours.
  millenniumSteamPackage = inputs.millennium.packages.${pkgs.system}.millennium-steam;
in
{
  home.packages = [
    millenniumSteamPackage
  ];
  
  programs.steam = {
    enable = true;
    package = millenniumSteamPackage;
  };

  home.file = {
    ".local/share/Steam/millennium/themes/.keep".text = "";
    ".local/share/Steam/millennium/plugins/.keep".text = "";
  };
}
