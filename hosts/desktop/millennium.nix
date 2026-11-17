# hosts/desktop/millennium.nix
{ config, pkgs, inputs, ... }:

let
  # Pull the compiled package safely from Millennium's self-contained flake outputs
  millenniumSteamPackage = inputs.millennium.packages.${pkgs.system}.millennium-steam;
in
{
  # 1. Provide the direct Millennium package to your user environment
  home.packages = [
    millenniumSteamPackage
  ];

  # 2. Override your desktop shortcuts so launching Steam triggers Millennium instead
  xdg.desktopEntries = {
    steam = {
      name = "Steam (Millennium)";
      comment = "Application for managing and playing games on Steam with Millennium UI";
      exec = "${millenniumSteamPackage}/bin/steam %U";
      icon = "steam";
      terminal = false;
      categories = [ "Network" "FileTransfer" "Game" ];
      mimeType = [ "x-scheme-handler/steam" "x-scheme-handler/steamlink" ];
      settings = {
        PrefersNonDefaultGPU = "true";
      };
    };
  };

  # 3. Maintain asset directories matching steambrew.app standards
  home.file = {
    ".local/share/Steam/millennium/themes/.keep".text = "";
    ".local/share/Steam/millennium/plugins/.keep".text = "";
  };
}
