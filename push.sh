#!/bin/bash

# Push
rm -r release
mkdir release
cp cart.nes release/cart.nes
cp README release/README
~/butler push release hundredrabbits/donsol:nes
~/butler status hundredrabbits/donsol
rm -r release
