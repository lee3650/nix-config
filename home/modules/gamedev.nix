{ pkgs, ... }:
{
  home.packages = with pkgs; [
    blender
    aseprite
    renderdoc
    sfxr-qt
    unityhub
    dotnetCorePackages.sdk_10_0
  ];

  programs.git.lfs.enable = true;

  programs.vscode = {
    enable = true;
    profiles.default.extensions = with pkgs.vscode-extensions; [
      ms-dotnettools.csharp
      ms-dotnettools.csdevkit
      visualstudiotoolsforunity.vstuc
    ];
  };
}
