{ config, pkgs, inputs, ... }:

{

   # Enable OpenGL/Vulkan (Mesa)
  hardware.graphics = {
     enable = true;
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
}
