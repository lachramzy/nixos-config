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
    obsidian
    obs-studio
    osu-lazer-bin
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
