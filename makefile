ID=donsol
DIR=~/roms
ASM=uxncli ${DIR}/drifblim.rom
LIN=uxncli ${DIR}/uxnlin.rom
EMU=uxn11
ROM=bin/${ID}.rom

all: ${ROM}

clean:
	@ rm -f ${ROM} ${ROM}.sym
lint:
	@ ${LIN} src/${ID}.tal
test:
	@ ${EMU} ${ROM} lemon15x12.icn
run: ${ROM}
	@ ${EMU} ${ROM}
install: ${ROM}
	@ cp ${ROM} ${DIR}
uninstall:
	@ rm -f ${DIR}/${ID}.rom
push: ${ROM}
	@ ~/bin/butler push ${ROM} hundredrabbits/${ID}:uxn
	@ ~/bin/butler push bin/bundle.zip hundredrabbits/${ID}:uxn5
bin/bundle.zip: ${ROM} bin/format-js.rom
	@ mkdir -p bin/html
	@ cp -r ../uxn5/* bin/html/
	@ cp ${ROM} boot_rom
	@ uxncli bin/format-js.rom boot_rom > bin/html/src/boot.js
	@ echo " const default_zoom = 2" >> bin/html/src/boot.js
	@ rm boot_rom
	@ zip bin/bundle bin/html/* bin/html/src/* bin/html/src/devices/*

.PHONY: all clean lint run install uninstall push

${ROM}: src/*
	@ mkdir -p bin && ${ASM} src/${ID}.tal ${ROM}

bin/format-js.rom: etc/format-js.tal
	@ mkdir -p bin
	@ ${ASM} etc/format-js.tal bin/format-js.rom
