{
  lib,
  fetchFromGitHub,
  rustPlatform,
  pkg-config,
  udev,
}:
rustPlatform.buildRustPackage rec {
  pname = "wlink";
  version = "git";
  nativeBuildInputs = [
    pkg-config
  ];
  buildInputs = [
    udev.dev
  ];
  src = fetchFromGitHub {
    owner = "ch32-rs";
    repo = pname;
    rev = "97575ad4d1550b576774a5198a645124a3d07eda";
    hash = "sha256-ZMUf10AIJLfY7rf3pPGrc4RplHEtFYiVweHKIcxNKNg=";
  };
  cargoHash = "sha256-+42hOf3lemXrGpxhgfBBD1ymVePfuJB9BmAYPcoTreQ=";
}
