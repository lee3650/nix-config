{ pkgs, ... }:
{
  home.packages = with pkgs; [
    blender
    aseprite
    renderdoc
    sfxr-qt
  ];

  programs.git.lfs.enable = true;
}
