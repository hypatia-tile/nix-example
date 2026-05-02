{
  description = "Build my tool with Nix";

  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

  outputs = {
    self,
    nixpkgs,
  }: let
    system = "aarch64-darwin";
    pkgs = import nixpkgs {inherit system;};
  in {
    packages.${system}.default = pkgs.stdenv.mkDerivation {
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
        cp po $out/bin/
      '';
    };

    devShells.${system}.default = pkgs.mkShell {
      packages = [
        pkgs.clang
        pkgs.gnumake
      ];
    };
  };
}
