; see GetPlayerField (home/player.asm) and Players (data/players/players.asm)

; player characters
	const_def
	const PLAYER_CHRIS
	const PLAYER_KRIS
	const PLAYER_GREEN
DEF NUM_PLAYER_CHARACTERS EQU const_value

; field ids in the Players table
rsreset
DEF PLAYERDATA_STATE_SPRITES  rw
DEF PLAYERDATA_OW_PAL         rb
DEF PLAYERDATA_DEFAULT_SPRITE rw
DEF PLAYERDATA_FISHING_SPRITE rw
DEF PLAYERDATA_FRONTPIC       rw
DEF PLAYERDATA_BACKPIC        rw
DEF PLAYERDATA_PIC_PAL        rw
DEF PLAYERDATA_LENGTH EQU _RS
; see data/players/objects.asm

	const_def
	const PLAYER_1 ; 0
	const PLAYER_2 ; 1
	const PLAYER_3 ; 2
	const PLAYER_4 ; 3
; maximum number of participants in a level (1 is the human player and MAX_PLAYERS-1 are AI players)
DEF MAX_PLAYERS EQU const_value

; player character types (see data/players/objects.asm)
	const_def
	const PLAYER_DEFAULT_MALE   ; 0
	const PLAYER_DEFAULT_FEMALE ; 1
	const PLAYER_YOUNGSTER_1    ; 2
	const PLAYER_YOUNGSTER_2    ; 3
	const PLAYER_YOUNGSTER_3    ; 4
	const PLAYER_BUG_CATCHER_1  ; 5
DEF NUM_PLAYER_CHARACTERS EQU const_value
