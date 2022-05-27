#!/bin/sh -e

echo "Cleaning.."
rm -rf bin
mkdir bin

if [ -e "$HOME/roms/uxnlin.rom" ]
then
	echo "Linting.."
	uxncli $HOME/roms/uxnlin.rom src/donsol.tal
fi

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
