# mrs_toolchain_dir is one of:
# - OpenOCD/OpenOCD
# - Toolchain/RISC-V Embedded GCC
# - Toolchain/RISC-V Embedded GCC12
{
  mrs_toolchain_dir ? "Toolchain/RISC-V Embedded GCC",
}: {
  lib,
  stdenv,
  requireFile,
  autoPatchelfHook,
  hidapi,
  libjaylink,
  libusb1,
  mrs_toolchain_version ? "2.4.0",
  mrs_toolchain_hash ? "sha256-H65ZPSfiRGbxfC3w/QD3RhQ/WH/jPpEqeONRQv74Km0=",
}:
stdenv.mkDerivation rec {
  pname = "gcc-risc-v-embedded";
  version = mrs_toolchain_version;

  src = requireFile {
    name = "MRS_Toolchain_Linux_X64_V240.tar.xz";
    hash = mrs_toolchain_hash;
    url = "https://www.mounriver.com/download";
  };

  sourceRoot = ".";

  buildInputs = [autoPatchelfHook hidapi libjaylink libusb1];

  dontConfigure = true;
  dontBuild = true;
  dontUpdateAutotoolsGnuConfigScripts = true;
  dontStrip = true;

  installPhase = ''
    mkdir -p $out/
    cp -r "${mrs_toolchain_dir}/." $out
  '';

  meta = {
  };
}
