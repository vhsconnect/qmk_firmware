# vhsconnect Corne — build & flash helpers.
#
#   make -C keyboards/vhsconnect help     this text
#   make -C keyboards/vhsconnect shell     open the Nix dev shell (qmk, avr-gcc, dfu-programmer, ...)
#   make -C keyboards/vhsconnect build     qmk compile -> .build/vhsconnect_corne_default.hex
#   make -C keyboards/vhsconnect flash     build, then flash one half (run once per half; uses sudo)
#   make -C keyboards/vhsconnect clean     remove build output for this keyboard/keymap
#
# `flash` waits for a half in DFU mode: reset it with the boot/HWB pad grounded.
# Override the keymap with e.g.  make -C keyboards/vhsconnect flash KM=other

KB   ?= vhsconnect/corne
KM   ?= default
ROOT := $(abspath $(dir $(lastword $(MAKEFILE_LIST)))../..)
DEV  := nix develop $(ROOT)/keyboards/vhsconnect
HEX  := $(ROOT)/.build/$(subst /,_,$(KB))_$(KM).hex

.DEFAULT_GOAL := help
.PHONY: help shell build flash clean

help:
	@sed -n 's/^#   //p' $(lastword $(MAKEFILE_LIST))

shell:
	@cd $(ROOT) && $(DEV)

build:
	cd $(ROOT) && $(DEV) -c qmk compile -kb $(KB) -km $(KM)

flash: build
	cd $(ROOT) && $(DEV) -c sudo --preserve-env=PATH,QMK_HOME qmk flash $(HEX)

clean:
	cd $(ROOT) && $(DEV) -c qmk clean -kb $(KB) -km $(KM)
