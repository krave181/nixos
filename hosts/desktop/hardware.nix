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
  
  hardware.amdgpu.initrd.enable = true;
  
  # Load the amdgpu kernel driver early during boot
  boot.initrd.kernelModules = [ "amdgpu" ];

  #  Ensure up-to-date firmware is included (required for RDNA 4 / RX 9000 series)
  hardware.enableRedistributableFirmware = true;
  #boot.kernelPackages = pkgs.linuxPackages_latest;



}
