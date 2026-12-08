{ lib, stdenv, fetchurl, makeWrapper, pkgs }:

let
  version = "0.16.3";

  sources = {
    "aarch64-darwin" = {
      url = "https://terminal-browser.sh/install/dl/stable/v0.16.3/terminal-browser-darwin-arm64.tar.gz";
      sha256 = "42e894a411f54ca9a55237f6c654c9c7a90f45966ff74d4d9b36ae0d608dbe87";
    };
    "x86_64-darwin" = {
      url = "https://terminal-browser.sh/install/dl/stable/v0.16.3/terminal-browser-darwin-x64.tar.gz";
      sha256 = "e867238ff3c4717ea129a2af996dfbbf8d2783bb593d72779b158feac68bfb24";
    };
    "aarch64-linux" = {
      url = "https://terminal-browser.sh/install/dl/stable/v0.16.3/terminal-browser-linux-arm64.tar.gz";
      sha256 = "805201d715a6c684c8c1d5187d90639f077f8ffae68934e1197bcd0d13682037";
    };
    "x86_64-linux" = {
      url = "https://terminal-browser.sh/install/dl/stable/v0.16.3/terminal-browser-linux-x64.tar.gz";
      sha256 = "805201d715a6c684c8c1d5187d90639f077f8ffae68934e1197bcd0d13682037";
    };
  };

  srcInfo = sources.${stdenv.hostPlatform.system} or (throw "Unsupported system: ${stdenv.hostPlatform.system}");

  electronLibs = with pkgs; [
    alsa-lib at-spi2-atk atk cairo cups dbus expat glib gtk3
    libdrm libgbm libxkbcommon mesa nspr nss pango systemd
    xorg.libX11 xorg.libXcomposite xorg.libXdamage xorg.libXext
    xorg.libXfixes xorg.libXrandr xorg.libxcb
  ];
in
stdenv.mkDerivation {
  pname = "terminal-browser";
  inherit version;

  src = fetchurl {
    inherit (srcInfo) url sha256;
  };

  nativeBuildInputs = [ makeWrapper ] ++ lib.optionals stdenv.hostPlatform.isLinux [ pkgs.autoPatchelfHook ];

  buildInputs = lib.optionals stdenv.hostPlatform.isLinux electronLibs;

  installPhase = ''
      runHook preInstall

      mkdir -p $out/share/terminal-browser $out/bin
      cp -r ./* $out/share/terminal-browser/

      makeWrapper $out/share/terminal-browser/bin/terminal-browser $out/bin/terminal-browser \
        ${lib.optionalString stdenv.hostPlatform.isLinux ''--prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath electronLibs}"''}

      runHook postInstall
    '';
}
