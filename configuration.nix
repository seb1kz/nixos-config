{ config, pkgs, ... }:

{
  imports = [
    ./hardware-configuration.nix
  ];

  # Bootloader
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  # Sieć i czas
  networking.hostName = "nix";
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

  # window manager
  services.xserver.enable = true;
  services.xserver.displayManager.startx.enable = true;
  services.xserver.windowManager.oxwm.enable = true;

  programs.zsh = {
    enable = true;
    autosuggestions.enable = true;
    syntaxHighlighting.enable = true;
  };

  programs.starship = {
    enable = true;
    settings = {
      add_newline = false;
      character = {
        success_symbol = "[➜](bold green)";
        error_symbol = "[✗](bold red)";
      };
    };
  };

  programs.steam.enable = true;
  programs.java = {
    enable = true;
    package = pkgs.jdk21;
  };

  fonts.packages = with pkgs; [
    nerd-fonts.jetbrains-mono
  ];

  # Pakiety systemowe
  nixpkgs.config.allowUnfree = true;
  environment.systemPackages = with pkgs; [
    gcc
    rofi
    flameshot
    feh
    xrandr
    xinput
    git
    vim
    wget
    htop
    fastfetch
    alacritty
    librewolf
    keepassxc
    obs-studio
  ];

  system.stateVersion = "26.11";
}
