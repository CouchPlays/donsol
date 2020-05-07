#!/bin/bash

# Remove old

rm cart.nes

# Lint

node ./tools/lint6502

# Build

./tools/asm6 src/cart.asm cart.nes

# Run

fceux cart.nes
# fceux cart.nes --loadlua ~/Repositories/srht/donsol/tools/debug-zeropage.lua
# nestopia cart.nes