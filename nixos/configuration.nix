{ config, pkgs, ... }:

{
  imports = [
    ./hardware-configuration.nix
    <home-manager/nixos>
  ];

  # Bootloader & Silent Boot
  boot = {
    loader.systemd-boot = {
      enable = true;
      configurationLimit = 10;
    };
    loader.efi.canTouchEfiVariables = true;
    loader.timeout = 0;
    initrd.systemd.enable = true;

    consoleLogLevel = 0;
    initrd.verbose = false;
    plymouth.enable = true;
    kernelParams = [
      "quiet"
      "loglevel=0"
      "udev.log_level=0"
      "rd.udev.log_level=0"
      "systemd.show_status=false"
      "rd.systemd.show_status=false"
      "vt.global_cursor_default=0"
      "acpi_backlight=native"
    ];
  };

  # Networking
  networking.hostName = "nixos";
  networking.networkmanager.enable = true;

  # Time zone & Locale
  time.timeZone = "Asia/Kolkata";
  i18n.defaultLocale = "en_IN";
  i18n.extraLocaleSettings = {
    LC_ADDRESS = "en_IN";
    LC_IDENTIFICATION = "en_IN";
    LC_MEASUREMENT = "en_IN";
    LC_MONETARY = "en_IN";
    LC_NAME = "en_IN";
    LC_NUMERIC = "en_IN";
    LC_PAPER = "en_IN";
    LC_TELEPHONE = "en_IN";
    LC_TIME = "en_IN";
  };

  # Keymap & Caps/Escape swap at kernel/evdev level
  services.xserver.xkb.layout = "us";
  services.keyd = {
    enable = true;
    keyboards.default.settings.main = {
      capslock = "escape";
      escape = "capslock";
    };
  };

  # Audio
  security.rtkit.enable = true;
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    pulse.enable = true;
  };

  # Bluetooth & Graphics
  hardware.bluetooth.enable = true;
  services.blueman.enable = true;
  hardware.graphics.enable = true;

  # Power management
  services.power-profiles-daemon.enable = true;

  # Compressed RAM swap
  zramSwap.enable = true;

  # User Account
  users.users."kael" = {
    isNormalUser = true;
    description = "kael";
    extraGroups = [ "networkmanager" "wheel" ];
  };

  # Nix & GC Settings
  nixpkgs.config.allowUnfree = true;
  nix.settings.experimental-features = [
    "nix-command"
    "flakes"
  ];
  nix.optimise.automatic = true;
  nix.gc = {
    automatic = true;
    dates = "weekly";
    options = "--delete-older-than 14d";
  };

  # System-level Sway wrappers (PAM, polkit, swaylock)
  programs.sway.enable = true;

  # TUI Login Greeter (tuigreet)
  services.greetd = {
    enable = true;
    settings = {
      default_session = {
        command = "${pkgs.tuigreet}/bin/tuigreet --time --remember --remember-user-session --asterisks --cmd sway";
        user = "greeter";
      };
    };
  };

  # Prevent boot messages from bleeding over tuigreet on tty1
  systemd.services.greetd.serviceConfig = {
    Type = "idle";
    StandardInput = "tty";
    StandardOutput = "tty";
    StandardError = "journal";
    TTYReset = true;
    TTYVHangup = true;
    TTYVTDisallocate = true;
  };

  # Fonts
  fonts.packages = with pkgs; [
    nerd-fonts.jetbrains-mono
  ];

  # Extra Partitions
  fileSystems."/mnt/personal" = {
    device = "/dev/disk/by-uuid/5e28117f-c9c8-48e6-9b33-913deed87682";
    fsType = "ext4";
    options = [ "defaults" "nofail" ];
  };

  fileSystems."/mnt/misc" = {
    device = "/dev/disk/by-uuid/ff79b312-b53d-43cd-9256-8653514bb797";
    fsType = "ext4";
    options = [ "defaults" "nofail" ];
  };

  # Home Manager Integration
  home-manager.useGlobalPkgs = true;
  home-manager.useUserPackages = true;
  home-manager.backupFileExtension = "backup";
  home-manager.users.kael = import ./home.nix;

  system.stateVersion = "26.05";
}
