{pkgs ? import <nixpkgs> {}}:
pkgs.mkShell {
  packages = [
    pkgs.clang
    pkgs.gnumake
  ];
}
