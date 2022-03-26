#!/bin/sh -e

echo "Cleaning.."
rm -rf bin
mkdir bin

echo "Assembling.."
uxnasm src/donsol.tal bin/donsol.rom 

echo "Installing.."
if [ -d "$HOME/roms" ] && [ -e ./bin/donsol.rom ]
then
  cp ./bin/donsol.rom $HOME/roms
    echo "Installed in $HOME/roms" 
fi

if [ "${1}" = '--push' ]; 
then
  echo "Pushing.."
  ~/Applications/butler push bin/donsol.rom hundredrabbits/donsol:uxn
fi

echo "Running.."
uxnemu bin/donsol.rom
