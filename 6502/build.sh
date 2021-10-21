#!/bin/sh -e

# Remove old cart
rm -rf bin
mkdir bin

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
tools/asm6 src/cart.asm bin/cart.nes

if [ "${1}" = '--push' ]; 
then
  echo "Pushing.."
  ~/Applications/butler push bin/cart.rom hundredrabbits/donsol:nes
fi

# Run
# fceux cart.nes --loadlua zeropage.lua
fceux cart.nes 
