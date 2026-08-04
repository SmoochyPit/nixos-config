{ config, lib, pkgs, inputs, ... }:

{
  imports =
    [ ./hardware-configuration.nix
    ];

  nixpkgs.config.packageOverrides = pkgs: with pkgs; {
    vim = vim-full.customize {
      vimrcConfig.customRC = ''
        source $VIMRUNTIME/defaults.vim

        set belloff=all
        set cursorlineopt=both
        set encoding=utf-8
        set expandtab
        set ignorecase
        set number
        set relativenumber
        set shiftwidth=2
        set tabstop=2
        set termguicolors
      '';
    };
  };

  nix.settings.experimental-features = [ "nix-command" "flakes" ];
  nixpkgs.config.allowUnfree = true;

  boot.loader = {
    systemd-boot.enable = true;
    efi.canTouchEfiVariables = true;
  };

  boot.kernelPackages = pkgs.linuxPackages_latest;

  networking = {
    hostName = "refract";
    networkmanager.enable = true;
  };

  time.timeZone = "America/Denver";

  i18n.defaultLocale = "en_US.UTF-8";

  console = {
    font = "Lat2-Terminus16";
    keyMap = "us";
    useXkbConfig = false;
  };

  security.polkit.enable = true;
  security.pam.services.smooch.enableGnomeKeyring = true;

  services.avahi = {
    enable = true;
    nssmdns4 = true;
    publish = {
      enable = true;
      addresses = true;
    };
  };

  services.gnome.gnome-keyring.enable = true;

  services.libinput = {
    enable = true;
    touchpad.tapping = false;
  };

  services.logind.settings.Login = {
    HandleLidSwitchExternalPower = "ignore";
  };

  services.printing.enable = true;

  services.pipewire = {
    enable = true;
    pulse.enable = true;
  };

  services.openssh = {
    enable = true;
    settings = {
      PasswordAuthentication = false;
      PermitRootLogin = "no";
    };
  };

  users.users.smooch = {
    description = "SmoochyPit";
    isNormalUser = true;
    extraGroups = [ "wheel" "networkmanager" ];
    shell = pkgs.fish;
    openssh.authorizedKeys.keys = [
      "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAICX03jJMvmjkiH+st7NCbX4H2yHsukDyrPRhtXu0JxzF"
    ];
  };

  programs.hyprland = {
    enable = true;
    withUWSM = true;
    xwayland.enable = true;
  };

  programs._1password.enable = true;
  programs._1password-gui.enable = true;

  xdg.portal = {
    enable = true;
    extraPortals = with pkgs; [ xdg-desktop-portal-hyprland ];
  };

  fonts.packages = with pkgs; [
    nerd-fonts.iosevka
    noto-fonts
    noto-fonts-cjk-sans
    noto-fonts-color-emoji
  ];

  programs.firefox.enable = true;

  programs.fish.enable = true;

  programs.git = {
    enable = true;
    config = {
      init = {
        defaultBranch = "main";
      };
    };
  };

  programs.seahorse.enable = true;

  environment.systemPackages = with pkgs; [
    w3m
    wget
  ];

  programs.vim = {
    enable = true;
    defaultEditor = true;
  };

  networking.firewall = {
    allowedTCPPorts = [ 22 ];
    allowedUDPPorts = [ 22 ];
  };

  system.stateVersion = "26.05"; # Do not change!
}
