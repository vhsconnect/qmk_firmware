# vhsconnect Corne

Corne (crkbd) clone — ATmega32U4 (Pro Micro footprint) with the Atmel DFU bootloader, OLED, no RGB.
Same firmware on both halves; USB goes in the left half.

Shortcuts: `make -C keyboards/vhsconnect shell | build | flash | clean` (`make help` lists them).

## Build

```sh
git add keyboards/vhsconnect   # once: Nix ignores untracked files
nix develop ./keyboards/vhsconnect
qmk compile -kb vhsconnect/corne -km default
```

Output: `.build/vhsconnect_corne_default.hex`. Commit the generated `flake.lock`.

## Flash

Reset the half into DFU (reset with the boot/HWB pad grounded), then:

```sh
sudo --preserve-env=PATH,QMK_HOME qmk flash .build/vhsconnect_corne_default.hex
```

`sudo` only because the DFU USB device is root-owned. Repeat for the other half.
