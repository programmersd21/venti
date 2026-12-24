{
  rustPlatform,
  lib,
}:
let
  cargoToml = fromTOML (builtins.readFile ../Cargo.toml);
in
rustPlatform.buildRustPackage {
  pname = "venti";
  version = cargoToml.package.version;

  src = lib.cleanSource ../.;

  cargoLock.lockFile = ../Cargo.lock;

  meta = {
    description = "fast quiet terminal multiplexer for linux";
    homepage = "https://github.com/programmersd21/venti";
    license = with lib.licenses; [
      mit
    ];
    mainProgram = "venti";
    platforms = lib.platforms.linux;
  };
}
