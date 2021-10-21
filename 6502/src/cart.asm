
;; Cart

	INCLUDE "src/head.asm"

;; include sprites

	.org $8000

Sprites:
	.incbin "src/sprite.chr"
	.org $C000

;; init

__INIT:                        ;
	INCLUDE "src/init.asm"

;; jump back to Forever, infinite loop

__MAIN:                        ;
	INCLUDE "src/main.asm"
	JMP __MAIN

;; NMI

__NMI:                         ;
	INCLUDE "src/nmi.asm"            ;
	RTI                          ; return from interrupt

;; includes

	INCLUDE "src/sound.asm"
	INCLUDE "src/helpers.asm"
	INCLUDE "src/splash.asm"
	INCLUDE "src/game.asm"
	INCLUDE "src/deck.asm"
	INCLUDE "src/player.asm"
	INCLUDE "src/room.asm"
	INCLUDE "src/tests.asm"
	INCLUDE "src/tables.asm"

;; vectors

	.pad $FFFA
	.dw __NMI
	.dw __INIT
	.dw 0
