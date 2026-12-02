{ config, pkgs, ... }:

let
  unstable = import <unstable> { config.allowUnfree = true; };
  dotfiles = "${config.home.homeDirectory}/infinage/dotfiles";
  link = path: config.lib.file.mkOutOfStoreSymlink "${dotfiles}/${path}";
in
{
  home.username = "kael";
  home.homeDirectory = "/home/kael";
  home.stateVersion = "26.05";

  # User packages
  home.packages = with pkgs; [
    # Editor / terminal
    neovim
    foot
    tmux

    # Shell / CLI
    git
    fd
    ripgrep
    fzf
    zoxide
    tree-sitter
    tealdeer
    unzip
    wl-clipboard
    unstable.pi-coding-agent

    # Development
    gcc
    python3
    python3Packages.jedi-language-server
    vscode-langservers-extracted
    typescript
    typescript-language-server
    unstable.nixd
    unstable.go
    unstable.gopls
    unstable.zig
    unstable.zls
    unstable.nodejs

    # Desktop
    firefox
    vlc
    imv
    obsidian
    slurp
    grim
    brightnessctl
    playerctl
    adwaita-icon-theme
    thunar

    # Sway / Wayland
    fuzzel
    waybar
    swaylock-effects
    swayidle
    pulseaudio
    wdisplays

    # Network / audio / bluetooth
    networkmanagerapplet
    pavucontrol

    # System monitoring
    btop
  ];

  # Idiomatic per-project env tool
  programs.direnv = {
    enable = true;
    nix-direnv.enable = true;
  };

  # Top-level home dotfiles (live-symlinked)
  home.file = {
    "bin".source = link "bin";
    ".tmux.conf".source = link ".tmux.conf";
    ".gitconfig".source = link ".gitconfig";
    ".bashrc".source = link ".bashrc";
    ".ssh/config".source = link ".ssh/config";
    ".pi".source = link ".pi";
  };

  # ~/.config entries
  xdg.configFile = {
    "sway".source = link ".config/sway";
    "nvim".source = link ".config/nvim";
    "foot".source = link ".config/foot";
    "fzf-lua".source = link ".config/fzf-lua";
    "waybar".source = link ".config/waybar";
    "fuzzel".source = link ".config/fuzzel";
    "zls.json".source = link ".config/zls.json";
  };

  # Enable dark theme
  gtk = {
    enable = true;
    gtk3.extraConfig.gtk-application-prefer-dark-theme = true;
    gtk4.extraConfig.gtk-application-prefer-dark-theme = true;
  };

  # Makes GTK4/libadwaita apps go dark
  dconf.settings."org/gnome/desktop/interface".color-scheme = "prefer-dark";
}
