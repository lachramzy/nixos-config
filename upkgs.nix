{ pkgsUnstable, ... }:

{
  environment.systemPackages = with pkgsUnstable; [
    cava
    easyeffects
    fastfetch
    ghostty
    gimp
    hyprlock
    hyprshot
    kdePackages.filelight
    libreoffice
    librewolf
    llama-cpp-rocm
    lutris
    lunar-client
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
