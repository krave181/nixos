{ config, pkgs, inputs, ... }:

{
   # Use the latest kernel to ensure full RDNA 4 (RX 9060) support
   boot.kernelPackages = pkgs.unstable.linuxPackages_latest;
 
   # Ensure the latest AMD firmware blobs are included
   hardware.firmware = [ pkgs.unstable.linux-firmware ];
 
   # Enable OpenGL/Vulkan (Mesa)
  hardware.graphics = {
     enable = tru
  };

  boot.initrd.kernelModules = [ "amdgpu" ];
  services.xserver.videoDrivers = [ "amdgpu" ];
  services.xserver.deviceSection = ''
    Option "TearFree" "true"
    Option "AsyncFlipSecondaries" "true"
    Option "VariableRefresh" "false"
  '';
  boot.kernelParams = [
    "amdgpu.dcdebugmask=0x10" # Disables Panel Self Refresh (PSR)
    "amdgpu.runpm=0"          # Prevents aggressive runtime power management sleep on DP ports
  ];
};
