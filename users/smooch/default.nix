{config, pkgs, lib, ... }:

{
  home.username = "smooch";
  home.homeDirectory = "/home/smooch";

  home.packages = with pkgs; [
    bat
    bibata-cursors
    brightnessctl
    btop
    dunst
    dotter
    fish
    kitty
    pulsemixer
    starship
    tmux
    wallust
    waybar
    wofi
    yazi

    xz
    p7zip
  ];

  home.pointerCursor = {
    gtk.enable = true;
    package = pkgs.bibata-cursors;
    name = "Bibata-Modern-Classic";
    size = 16;
  };

  gtk = {
    enable = true;
    
    theme = {
      package = pkgs.flat-remix-gtk;
      name = "Flat-Remix-GTK-Grey-Darkest";
    };

    iconTheme = {
      package = pkgs.adwaita-icon-theme;
      name = "Adwaita";
    };

    font = {
      name = "Sans";
      size = 11;
    };
  };

  wayland.windowManager.hyprland = {
    enable = true;
    package = null; # Install by NixOS module instead
    portalPackage = null; # Install by NixOS module instead
    systemd.enable = false; # Handled by uwsm 
  };

  services.hyprpolkitagent.enable = true;

  programs.git = {
    enable = true;
    settings = {
      user = {
        name = "SmoochyPit";
        email = "smoochypit@gmail.com";
        signingkey = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIH14oXLzqimoY+riW30DqsVvXOGRlN6UCcfOPUD7A5ee";
      };
      gpg.format = "ssh";
      "gpg \"ssh\"".program = "${pkgs._1password-gui}/bin/op-ssh-sign";
      commit.gpgsign = true;
    };
  };

  programs.ssh = {
    enable = true;
    enableDefaultConfig = false;
    includes = [
      "~/.ssh/1Password/config"
    ];
    settings = {
      "Host *" = {
        IdentityAgent = "~/.1password/agent.sock";
      };
    };
  };

  programs.vesktop.enable = true;

  xdg.configFile."uwsm/env".source = "${config.home.sessionVariablesPackage}/etc/profile.d/hm-session-vars.sh";

  home.stateVersion = "26.05";
}
