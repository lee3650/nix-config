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
    displayManager.sddm = {
      enable = true;
      wayland.enable = true;
    };
    desktopManager.plasma6.enable = true;
    pipewire = {
      enable = true;
      alsa.enable = true;
      alsa.support32Bit = true;
      pulse.enable = true;
      wireplumber.enable = true;
    };
    xserver.videoDrivers = [ "nvidia" ];
    udisks2.enable = true;
    keyd = {
      enable = true;
      keyboards.default = {
        ids = [ "*" ];
        settings.main.capslock = "backspace";
      };
    };
  };

  users.users.islee = {
    isNormalUser = true;
    extraGroups = [
      "wheel"
      "docker"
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

    "/mnt/windows" = {
      device = "/dev/disk/by-uuid/CCEEC697EEC678EA";
      fsType = "ntfs3";
      options = [
        "uid=1000"
        "gid=100"
        "dmask=022"
        "fmask=133"
        "windows_names"
        "nofail"
        "x-systemd.automount"
      ];
    };
  };

  programs = {
    nix-ld.enable = true;
    zsh.enable = true;
  };

  virtualisation.docker.enable = true;

  security.rtkit.enable = true;

  environment.systemPackages = with pkgs; [
    vim
    wget
    git
    kitty
  ];

  fonts.packages = with pkgs; [
    noto-fonts
  ];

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
