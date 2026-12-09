{ pkgs, ... }:

{
  nixpkgs.config.allowUnfree = true;

  # FONTS
  fonts = {
    packages = with pkgs; [
      noto-fonts
      nerd-fonts.fira-code
      nerd-fonts.jetbrains-mono
      nerd-fonts.iosevka
      nerd-fonts.hack
      noto-fonts-cjk-sans
      noto-fonts-cjk-serif
    ];
    enableDefaultPackages = true;
    fontconfig = {
      defaultFonts = {
        monospace = [ "JetBrainsMono Nerd Font" ];
        sansSerif = [ "Noto Sans CJK JP" ];
        serif = [ "Noto Serif CJK JP" ];
      };
    };
  };

  # STABLE PACKAGES
  environment.systemPackages = with pkgs; [
    adwaita-icon-theme
    alsa-plugins
    alsa-utils
    ani-cli
    btop
    celluloid
    cmake
    croc
    curl
    discord
    ddcutil
    ethtool
    exodus
    ffmpeg-full
    furmark
    gamescope
    gammastep
    geekbench
    git
    git-crypt
    gnome-keyring
    gnome-themes-extra
    gptfdisk
    kdePackages.qtwayland
    lact
    libsecret
    lutris
    memtest_vulkan
    mpv
    nixpkgs-fmt
    nix-output-monitor
    playerctl
    polychromatic
    protonup-qt
    protontricks
    proton-vpn-cli
    psmisc
    python3
    p7zip
    ripgrep
    stress-ng
    s-tui
    termdown
    tty-clock
    umu-launcher
    unrar
    unzip
    vim
    wget
    winetricks
    wineWow64Packages.stable
    wireguard-tools
    wl-clipboard
    yazi
    yt-dlp
    zip
  ];

  # USER PACKAGES
  users.users.lachlan.packages = with pkgs; [
    tree
  ];

  # STEAM
  programs.steam = {
    enable = true;
    extraCompatPackages = with pkgs; [
      proton-ge-bin
    ];
    remotePlay.openFirewall = false;
    localNetworkGameTransfers.openFirewall = false;
  };
  programs.gamemode.enable = true;
  programs.gamescope.enable = true;

  # EXODUS BUG
  nixpkgs.overlays = [
    (final: prev: {
      exodus = prev.exodus.overrideAttrs (old: rec {
        version = "26.12.2";
        src = final.requireFile {
          name = "exodus-linux-x64-${version}.zip";
          url = "https://downloads.exodus.com/releases/exodus-linux-x64-${version}.zip";
          hash = "sha256-OouzXIYMTi3jj9jfwVYtAGP/leSsBSidDD99APyINhs=";
        };
      });
    })
  ];
}
