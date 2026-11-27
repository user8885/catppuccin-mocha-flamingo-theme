{
    stdenv,
}:

stdenv.mkDerivation {
    pname = "catppuccin-mocha-flaming-theme";
    version = "0.1";
    
    src = ./themes;

    installPhase = ''
    mkdir -p $out/share/themes
    cp -r gtk/* $out/share/themes
    '';
}
