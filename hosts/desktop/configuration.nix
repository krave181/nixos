{ config, pkgs, inputs, ... }:

{
  imports = [

    ./hardware-configuration.nix
    ./hardware.nix
    ./users.nix
    ./services.nix
    ./audio-recording.nix  
    ./filesystems.nix  
#    ./fonts.nix 
    ./networking.nix
    ./virtualization.nix
    ./user_packages.nix
#    ./tools.nix
#     ./video.nix
  ];


  nixpkgs.overlays = [
    (final: prev: {
      yt-dlp = prev.yt-dlp.override {
        javascriptSupport = false;
      };
    })
  ];

  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;
  
  boot.kernel.sysctl = {
    "fs.file-max" = 20971562;
  };

  # Basic system settings
  time.timeZone = "America/New_York";
  system.stateVersion = "25.11";


  # Nix settings
  nix.settings = {
    experimental-features = [ "nix-command" "flakes" ];
    download-buffer-size = 734003200;
  };

  nixpkgs.config.allowUnfree = true;

  nix.gc = {
  automatic = true;
  dates = "monthly";
  options = "--delete-older-than 30d";
  };

 # environment.sessionVariables = {
 # vblank_mode = "0";
 # };
}
