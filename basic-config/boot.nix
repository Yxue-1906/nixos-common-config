{ pkgs, ... }: {

  boot.kernelPackages = pkgs.linuxPackages_6_12;

  # Use the systemd boot loader.
  boot.loader = {
    systemd-boot.enable = true;
    efi.canTouchEfiVariables = true;
    timeout = 8;
  };
}
