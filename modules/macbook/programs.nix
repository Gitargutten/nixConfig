{ pkgs, ...}:

{
  home.packages = with pkgs; [
    ffmpeg
    imagemagick
    magic-wormhole
    mole-cleaner
    poppler
    qrencode
    yt-dlp
  ];
}
