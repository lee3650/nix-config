_:
{
  imports = [
    ./modules/git.nix
    ./modules/zsh.nix
    ./modules/ssh.nix
    ./modules/firefox.nix
    ./modules/nvim.nix
    ./modules/tmux.nix
    ./modules/btop.nix
    ./modules/packages.nix
    ./modules/gamedev.nix
  ];

  home = {
    username = "islee";
    homeDirectory = "/home/islee";
    stateVersion = "26.05";
  };
}
