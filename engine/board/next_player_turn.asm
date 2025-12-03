GotoNextPlayerScript::
	callasm .RotateTurnPlayer
	reanchormap
	wait 500
	reloadmaptonextplayer
	end

.RotateTurnPlayer:
; backup state of player being rotated out
	ld a, [wCurTurnPlayer]
	ld hl, wPlayer1Location
	ld bc, wPlayer2Location - wPlayer1Location
	call AddNTimes
	ld a, [wMapGroup]
	ld [hli], a ; wPlayer*MapGroup
	ld a, [wMapNumber]
	ld [hli], a ; wPlayer*MapNumber
	ld a, [wYCoord]
	ld [hli], a ; wPlayer*YCoord
	ld a, [wXCoord]
	ld [hli], a ; wPlayer*XCoord
	ld a, [wCurSpace]
	ld [hl], a ; wPlayer*CurSpace
	ld a, [wCurTurnPlayer]
	ld hl, wPlayer1State
	ld c, a
	ld b, 0
	add hl, bc
	ld a, [wPlayerState]
	ld [hl], a ; wPlayer*State
; rotate turn player
	ld hl, wNumLevelPlayers
	ld a, [wCurTurnPlayer]
	inc a
	cp [hl]
	jr c, .this_player_ok
	xor a ; PLAYER_1
.this_player_ok
	ld [wCurTurnPlayer], a
	ret
