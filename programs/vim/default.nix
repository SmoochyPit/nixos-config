{ config, pkgs, lib, ... }:

{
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

  programs.vim = {
    enable = true;
    defaultEditor = true;
  };
}
