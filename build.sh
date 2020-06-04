#!/bin/bash

# Remove old cart
if test -f "cart.nes"; then
  echo "Removing old cart."
  rm cart.nes
fi

# If asm6 is not built, build it.
if test -f "assembler/asm6"; then
  echo "Assembler is ready."
else 
  echo "Compiling assembler."
  tcc assembler/asm6.c -o assembler/asm6
fi

# Lint source
# node tools/lint6502.js

# Build new cart
echo "Assembling new cart."
assembler/asm6 src/cart.asm cart.nes

# Run
# fceux cart.nes --loadlua debug.lua
