{ pkgsUnstable, ... }:

{
  environment.systemPackages = with pkgsUnstable; [
    cava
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
    obsidian
    obs-studio
    osu-lazer-bin
    prismlauncher
    protonup-qt
    pulsemixer
    qbittorrent
    spotify
    swayimg
  ];

  programs.firefox = {
    enable = true;
    package = pkgsUnstable.librewolf;
  };
}
