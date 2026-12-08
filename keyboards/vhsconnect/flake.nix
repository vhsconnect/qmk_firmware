# Dev shell for building / flashing the vhsconnect Corne (crkbd) QMK firmware.
#
# This file deliberately lives in keyboards/vhsconnect/ instead of the repo root:
# Nix copies a flake's directory into the store every time you enter the shell, and
# the full QMK tree is ~22k files. Keeping the flake here means only the handful of
# files in this directory get copied, no matter how often the keymap changes.
#
# Usage (from anywhere inside the repo):
#   nix develop ./keyboards/vhsconnect                                   # interactive shell
#   nix develop ./keyboards/vhsconnect -c qmk compile -kb vhsconnect/corne -km default
#
# First run resolves nixpkgs and writes keyboards/vhsconnect/flake.lock -> commit it.
# Bump the toolchain later with:  nix flake update ./keyboards/vhsconnect
{
  description = "QMK build/flash environment for vhsconnect/corne (Pro Micro, ATmega32U4)";

  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.05";

  outputs = { self, nixpkgs }:
    let
      systems = [ "x86_64-linux" "aarch64-linux" ];
      forAllSystems = nixpkgs.lib.genAttrs systems;
    in
    {
      devShells = forAllSystems (system:
        let
          pkgs = nixpkgs.legacyPackages.${system};
          avr = pkgs.pkgsCross.avr;
        in
        {
          default = pkgs.mkShellNoCC {
            packages = [
              pkgs.qmk                              # QMK CLI; also pulls in the toolchain below
              avr.buildPackages.gcc                 # avr-gcc (wrapped)
              avr.buildPackages.binutils            # avr-objcopy / avr-size / ...
              # NB: `avr.libc` is a spliced value; `packages` go through mkDerivation's
              # nativeBuildInputs, which would pick the build/host slice (= glibc).
              # Select the host->target slice explicitly to get avr-libc into the shell.
              avr.pkgsHostTarget.libc
              pkgs.avrdude                          # Caterina / avr109 flashing (Pro Micro)
              pkgs.gnumake                          # `qmk compile` shells out to make
              pkgs.git
            ];

            shellHook = ''
              # Make the QMK CLI treat this checkout as QMK_HOME so that neither
              # `qmk setup` nor ~/.config/qmk/qmk.ini is needed.
              export QMK_HOME="$(git rev-parse --show-toplevel 2>/dev/null || echo "$PWD")"
            '';
          };
        });
    };
}
