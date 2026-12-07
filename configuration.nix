{ config, pkgs, ... }:

{
  imports = [
    ./hardware-configuration.nix
  ];

  # Bootloader
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  # Sieć i czas
  networking.hostName = "nixos";
  networking.networkmanager.enable = true;
  time.timeZone = "Europe/Warsaw";

  # Język i układ klawiatury
  i18n.defaultLocale = "pl_PL.UTF-8";
  console.keyMap = "pl2";
  services.xserver.xkb = {
    layout = "pl";
    variant = "";
  };

  # Grafika i NVIDIA
  hardware.graphics.enable = true;
  services.xserver.videoDrivers = [ "nvidia" ];
  hardware.nvidia = {
    open = true;
    modesetting.enable = true;
  };

  # Środowisko (lekki setup: ly + dwm)
  services.displayManager.ly.enable = true;
  services.xserver = {
    enable = true;
    windowManager.dwm = {
      enable = true;
      package = pkgs.dwm.overrideAttrs (old: {
        src = /etc/nixos/dwm;
      });
    };
  };

  # Dźwięk (PipeWire)
  security.rtkit.enable = true;
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
  };

  # Wydajność / ZRAM
  zramSwap.enable = true;
  services.power-profiles-daemon.enable = true;

  # Użytkownik i powłoka
  users.users.sebastian = {
    isNormalUser = true;
    description = "sebastian";
    extraGroups = [ "networkmanager" "wheel" "video" "input" "audio" ];
    shell = pkgs.zsh;
  };

  programs.zsh = {
    enable = true;
    autosuggestions.enable = true;
    syntaxHighlighting.enable = true;
    ohMyZsh = {
      enable = true;
      theme = "cloud";
      plugins = [ "git" ];
    };
  };

  # Programy z dedykowanymi modułami
  programs.steam.enable = true;
  programs.java = {
    enable = true;
    package = pkgs.jdk21;
  };

  # Czcionki
  fonts.packages = with pkgs; [
    jetbrains-mono
    nerd-fonts.comic-shanns-mono
  ];

  # Pakiety systemowe
  nixpkgs.config.allowUnfree = true;
  environment.systemPackages = with pkgs; [
    gcc
    git
    vim
    wget
    htop
    fastfetch
    alacritty
    librewolf
    keepassxc
    obsidian
    gimp
    obs-studio
    prismlauncher
    osu-lazer
    (slstatus.overrideAttrs (old: {
      src = /etc/nixos/slstatus;
    }))
  ];

  system.stateVersion = "26.05";
}
