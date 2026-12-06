{ pkgs, ... }:
{
  imports = [
    ./modules/git.nix
    ./modules/zsh.nix
    ./modules/firefox.nix
    ./modules/niri.nix
    ./modules/noctalia.nix
    ./modules/nvim.nix
    ./modules/yazi.nix
    ./modules/imv.nix
    ./modules/vlc.nix
    ./modules/libreoffice.nix
    ./modules/kitty.nix
    ./modules/tmux.nix
    ./modules/fuzzel.nix
    ./modules/gtk.nix
    ./modules/btop.nix
    ./modules/fastfetch.nix
    ./modules/packages.nix
    ./modules/udiskie.nix
    ./modules/polkit.nix
    ./modules/gamedev.nix
  ];

  home = {
    username = "islee";
    homeDirectory = "/home/islee";
    stateVersion = "26.05";

    pointerCursor = {
      enable = true;
      name = "Bibata-Modern-Classic";
      package = pkgs.bibata-cursors;
      size = 24;
      gtk.enable = true;
    };
  };
}
