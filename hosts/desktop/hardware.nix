{ config, pkgs, lib, ... }:

{
  # Bootloader
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  boot.supportedFilesystems = [ "nfs" ];

  # Hardware
  hardware.bluetooth.enable = true;
  hardware.bluetooth.powerOnBoot = true;

  hardware.rtl-sdr.enable = true;

  hardware.logitech.wireless = {
    enable = true;
    enableGraphical = true;
  };

  # Disable PulseAudio (using PipeWire instead)
  services.pulseaudio.enable = false;
}
