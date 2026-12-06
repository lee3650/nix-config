{
  config,
  lib,
  pkgs,
  ...
}:

{
  imports = [
    ./hardware-configuration.nix
  ];

  boot = {
    loader = {
      systemd-boot = {
        enable = true;
        configurationLimit = 10;
        edk2-uefi-shell.enable = false;
        # CLAUDE todo - link windows bootloader
      };
      efi.canTouchEfiVariables = true;
    };

    # Use latest kernel.
    kernelPackages = pkgs.linuxPackages_latest;

    kernel.sysctl."vm.swappiness" = 0;
  };

  networking.hostName = "nixos-pc";

  networking.networkmanager.enable = true;

  time.timeZone = "America/Chicago";

  services = {
    displayManager.ly.enable = true;
    pipewire = {
      enable = true;
      alsa.enable = true;
      alsa.support32Bit = true;
      pulse.enable = true;
      wireplumber.enable = true;
    };
    xserver.videoDrivers = [ "nvidia" ];
    udisks2.enable = true;
  };

  users.users.islee = {
    isNormalUser = true;
    extraGroups = [
      "wheel"
    ];
    shell = pkgs.zsh;
    packages = with pkgs; [
      tree
    ];
  };

  fileSystems = {
    "/".options = [
      "compress=zstd"
      "noatime"
      "discard=async"
      "space_cache=v2"
    ];

    # CLAUDE todo - figure out how to mount windows filesystem
  };

  programs = {
    nix-ld.enable = true;
    xwayland.enable = true;
    zsh.enable = true;
    niri = {
      enable = true;
      useNautilus = false;
    };
  };

  xdg.portal.extraPortals = [ pkgs.xdg-desktop-portal-gtk ];

  security.rtkit.enable = true;

  environment.systemPackages = with pkgs; [
    vim
    wget
    git
    kitty
    wireplumber # provides wpctl, used by niri's volume/mic binds
    xwayland-satellite
  ];

  fonts.packages = with pkgs; [
    #nerd-fonts.jetbrains-mono
    maple-mono.NF-unhinted
    noto-fonts
  ];

  # without an explicit sans-serif, GTK's default Cantarell falls back to
  # Noto Sans CJK, which renders latin text at CJK widths
  fonts.fontconfig.defaultFonts = {
    sansSerif = [
      "Noto Sans"
      "Noto Sans CJK SC"
    ];
    serif = [
      "Noto Serif"
      "Noto Serif CJK SC"
    ];
    monospace = [ "Maple Mono NF" ];
    emoji = [ "Noto Color Emoji" ];
  };

  nix.settings.experimental-features = [
    "nix-command"
    "flakes"
  ];

  nixpkgs.config.allowUnfree = true;

  programs = {
    steam = {
      enable = true;
      extraCompatPackages = [ pkgs.proton-ge-bin ];
    };
    gamescope.enable = true;
  };

  hardware.graphics = {
    enable = true;
    enable32Bit = true;
  };

  hardware.nvidia = {
    modesetting.enable = true;
    open = true;
    nvidiaSettings = true;
    package = config.boot.kernelPackages.nvidiaPackages.stable;
    powerManagement.enable = true;
  };

  system.stateVersion = "26.05";
}
