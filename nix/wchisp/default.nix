{
  lib,
  fetchFromGitHub,
  rustPlatform,
  pkg-config,
  libusb1,
}:
rustPlatform.buildRustPackage rec {
  pname = "wchisp";
  version = "git";
  nativeBuildInputs = [pkg-config];
  buildInputs = [libusb1];
  src = fetchFromGitHub {
    owner = "ch32-rs";
    repo = pname;
    rev = "f51b1ce729d1b3e85e3756ce41c1fb29f1a39dd8";
    hash = "sha256-I9ENwExUbjFYS0CXu8qjLj8zPjsu35OQazC4K2Hv59Y=";
  };
  cargoHash = "sha256-8EujHNXzvRf1lEdhRMlYuEr10+7yTb/MOTM0C9IgPg0=";
}
