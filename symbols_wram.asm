INIDISPQ        = $7E006A
NMITIMENQ       = $7E0097
HDMAENQ         = $7E009C
MDMAENQ         = $7E009E
HDMAENNEW       = $7E009F

; controller stuff around A5


TICK            = $7E00DE ; incremented during NMI when no lag
FRAME           = $7E00DF ; incremented at the end of NMI

; indexer for $0140
THING           = $7E0200


; used for RNG for certain things, +3 every frame
RNGF            = $7E0630

; game mode?
; 00 - round
; 01 - lesson
; 81 - vs COM
MODE            = $7E0691

ROUND           = $7E0699

MODULE          = $7E0802
BOARD           = $7E0820

; time left until wario/birdo phases
BTIME           = $7E0A20

; columns with free space
FREECCT         = $7E0A34
FREECOL         = $7E0A35


; count of color on the board
COLORS          = $7E0A5B

; list of available colors
CLIST           = $7E0A5C

; opponent ID
COMVS           = $7E1373

POSTGAME        = $7E138B      ; flags being on round 100+


P1POSE          = $7E140C
LIVES           = $7E144F

; copy of coins left when dropping
CNCPY           = $7E1ABA


; $7E5400 contains copy of board (but each item as 16 bit)
