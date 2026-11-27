{ config, pkgs, lib, ... }:

{
  programs.neovim = rec {
    enable = true;
    defaultEditor = true;
    initLua = lib.fileContents ./config/init.lua + 
      builtins.concatStringsSep "\n" (map (p: lib.fileContents ./config/plugins/${p.pname}.lua) plugins);
    vimAlias = true;
    plugins = with pkgs.vimPlugins; [
      nvim-tree-lua
      nvim-web-devicons
    ];
  };

  #environment.variables.EDITOR = "nvim";
}
