{ pkgs, ... }:
let
  # Backport of NixOS/nixpkgs#596428; drop once it reaches nixos-unstable
  discord = pkgs.discord.override {
    unwrappedDiscord = pkgs.discord.unwrappedDiscord.overrideAttrs (old: {
      nativeBuildInputs = old.nativeBuildInputs ++ [ pkgs.jq ];
      postInstall = old.postInstall + ''
        app=$out/opt/Discord
        jq --arg root "$app/modules" '. + { disableUpdater: true, localModulesRoot: $root }' \
          $app/resources/build_info.json > build_info.json
        install -m444 build_info.json $app/resources/build_info.json
      '';
    });
  };
in
{
  home.packages = with pkgs; [
    ripgrep
    nodejs
    gcc
    claude-code
    p7zip
    file
    wl-clipboard
    vlc
    libreoffice
    discord
    gh
    statix
    deadnix
    shellcheck
    jq
    fd
    taplo
    difftastic
    nvd
    nix-diff
    nix-tree
    nh
    obsidian
    gimp
    go
    delve
    golangci-lint
    python3
    tilt
    gnumake
    buf
  ];
}
