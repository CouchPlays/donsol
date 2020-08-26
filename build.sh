#!/bin/bash

# Remove old cart
if test -f "cart.nes"; then
  echo "Removing old cart."
  rm cart.nes
fi

# If asm6 is not built, build it.
if test -f "tools/asm6"; then
  echo "Assembler is ready."
else 
  echo "Compiling assembler."
  tcc tools/asm6.c -o tools/asm6
fi

# If lin6 is not built, build it.
if test -f "tools/lin6"; then
  echo "Linter is ready."
else 
  echo "Compiling linter."
  tcc tools/lin6.c -o tools/lin6
fi

# Lint project
for filename in src/*.asm; do
    [ -e "$filename" ] || continue
   	tools/lin6 -i "$filename"
done

# Build new cart
echo "Assembling new cart."
tools/asm6 src/cart.asm cart.nes

# Run
# fceux cart.nes --loadlua zeropage.lua
fceux cart.nes 
