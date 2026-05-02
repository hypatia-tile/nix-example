{pkgs ? import <nixpkgs> {}}:
pkgs.stdenv.mkDerivation {
  pname = "my-tool";
  version = "0.1.0";

  src = ./.;

  nativeBuildInputs = [
    pkgs.gnumake
    pkgs.clang
  ];

  buildPhase = ''
    make
  '';

  installPhase = ''
    mkdir -p $out/bin
    cp po $out/bin
  '';
}
