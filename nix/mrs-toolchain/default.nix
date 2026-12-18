args @ {
  lib,
  stdenv,
  requireFile,
  autoPatchelfHook,
  hidapi,
  libjaylink,
  libusb1,
  mrs_toolchain_version ? "2.4.0",
  mrs_toolchain_hash ? "sha256-H65ZPSfiRGbxfC3w/QD3RhQ/WH/jPpEqeONRQv74Km0=",
}: {
  openocd = (import ./base.nix {mrs_toolchain_dir = "OpenOCD/OpenOCD";}) args;
  riscv-embedded-gcc = (import ./base.nix {mrs_toolchain_dir = "Toolchain/RISC-V Embedded GCC";}) args;
  riscv-embedded-gcc12 = (import ./base.nix {mrs_toolchain_dir = "Toolchain/RISC-V Embedded GCC12";}) args;
}
