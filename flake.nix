{
  description = "Atom Intermediate Representation";

  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";
  inputs.nox.url = "github:playfairs/nox";
  inputs.nox.inputs.nixpkgs.follows = "nixpkgs";

  outputs = { self, nixpkgs, nox }:
    let
      systems = [ "aarch64-darwin" "x86_64-darwin" "aarch64-linux" "x86_64-linux" ];
      each = nixpkgs.lib.genAttrs systems;
    in {
      packages = each (system: let pkgs = import nixpkgs { inherit system; }; in {
        default = import ./nix/buildPackage.nix { inherit pkgs; nox = import ./nix/nox.nix { inherit pkgs; package = nox.packages.${system}.default; }; };
      });
      devShells = each (system: let pkgs = import nixpkgs { inherit system; }; in {
        default = import ./nix/devShell.nix { inherit pkgs; nox = import ./nix/nox.nix { inherit pkgs; package = nox.packages.${system}.default; }; };
      });
      formatter = each (system: import ./nix/formatter.nix { pkgs = import nixpkgs { inherit system; }; });
    };
}
