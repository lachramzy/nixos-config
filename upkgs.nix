{ pkgsUnstable, ... }:

{
  environment.systemPackages = with pkgsUnstable; [
    cava
    discord
    easyeffects
    fastfetch
    gamescope
    ghostty
    gimp
    hyprlock
    hyprshot
    kdePackages.filelight
    libreoffice
    librewolf
    llama-cpp-rocm
    lunar-client
    lutris
    obsidian
    obs-studio
    osu-lazer-bin
    prismlauncher
    protonup-qt
    pulsemixer
    qbittorrent
    spotify
    swayimg
    umu-launcher
  ];

  programs.firefox = {
    enable = true;
    package = pkgsUnstable.librewolf;
  };
}
