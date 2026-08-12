{ config, pkgs, lib, ... }:

{

  wayland.windowManager.hyprland = {
    enable = true;
    package = null; # Install by NixOS module instead
    portalPackage = null; # Install by NixOS module instead
    systemd.enable = false; # Handled by uwsm 
  };

  services.hyprpolkitagent.enable = true;

}
