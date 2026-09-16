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
push: ${ROM} bin/bundle.zip
	@ ~/bin/butler push ${ROM} hundredrabbits/${ID}:uxn-fami
	@ ~/bin/butler push bin/bundle.zip hundredrabbits/${ID}:uxn5-fami
bin/bundle.zip: ${ROM} bin/format-js.rom
	@ mkdir -p bin/html
	@ cp -r ../uxn5/* bin/html/
	@ cp ${ROM} boot_rom
	@ uxncli bin/format-js.rom boot_rom > bin/html/src/boot.js
	@ echo "const default_zoom = 2; const boot_ulz = 0; const keyctrl = 1;" >> bin/html/src/boot.js
	@ rm boot_rom
	@ cd bin/ && zip bundle html/* html/src/* html/src/devices/* html/media/* html/media/services/*

.PHONY: all clean lint run install uninstall push

${ROM}: src/*
	@ mkdir -p bin && ${ASM} src/${ID}.tal ${ROM}

bin/format-js.rom: etc/format-js.tal
	@ mkdir -p bin
	@ ${ASM} etc/format-js.tal bin/format-js.rom
