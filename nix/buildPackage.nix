{ pkgs, nox }:
pkgs.rustPlatform.buildRustPackage {
  pname = "atom-air";
  version = "2.1.0";
  src = ../.;
  cargoLock.lockFile = ../Cargo.lock;
  nativeBuildInputs = [ nox ];
  buildPhase = ''
    runHook preBuild
    nox setup build --release
    nox build --release
    runHook postBuild
  '';
  checkPhase = ''
    runHook preCheck
    nox test
    runHook postCheck
  '';
  installPhase = ''
    runHook preInstall
    mkdir -p "$out/lib"
    cp build/release/atom_air/atom_air "$out/lib/libatom_air.rlib"
    runHook postInstall
  '';
}
