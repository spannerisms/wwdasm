org $808000

;===================================================================================================

ROUTINE_808000:
|808000| LDA.b #$01
|808002| STA.w NMITIMEN
|808005| STA.b $97

|808007| STZ.w WRIO

|80800A| STZ.w WRMPYA
|80800D| STZ.w WRMPYB

|808010| STZ.w WRDIVL
|808013| STZ.w WRDIVH
|808016| STZ.w WRDIVB

|808019| STZ.w HTIME

|80801C| STZ.b $9A

|80801E| STZ.w HTIMEH
|808021| STZ.b $9B

|808023| STZ.w VTIME
|808026| STZ.b $98

|808028| STZ.w VTIMEH
|80802B| STZ.b $99

|80802D| STZ.w MDMAEN
|808030| STZ.w HDMAEN
|808033| STZ.b $9C
|808035| RTS

;===================================================================================================

ROUTINE_808036:
|808036| SEP #$30
|808038| LDA.b #$80
|80803A| STA.w INIDISP
|80803D| STA.b $6A
|80803F| LDA.b #$02
|808041| STA.w OBSEL
|808044| STA.b $6B
|808046| STZ.w OAMADDR
|808049| STZ.b $6C
|80804B| LDA.b #$80
|80804D| STA.w OAMADDRH
|808050| STA.b $6D
|808052| STZ.w OAMDATA
|808055| STZ.w OAMDATA
|808058| LDA.b #$09
|80805A| STA.w BGMODE
|80805D| STA.b $6E
|80805F| LDA.b #$07
|808061| STA.w MOSAIC
|808064| STA.b $6F
|808066| LDA.b #$01
|808068| STA.w BG1SC
|80806B| STA.b $70
|80806D| LDA.b #$09
|80806F| STA.w BG2SC
|808072| STA.b $71
|808074| LDA.b #$79
|808076| STA.w BG3SC
|808079| STA.b $72
|80807B| LDA.b #$01
|80807D| STZ.w BG4SC
|808080| STZ.b $73
|808082| LDA.b #$13
|808084| STA.w BG12NBA
|808087| STA.b $74
|808089| LDA.b #$07
|80808B| STA.w BG34NBA
|80808E| STA.b $75
|808090| STZ.w BG1HOFS
|808093| STZ.w BG1HOFS
|808096| STZ.w BG1VOFS
|808099| STZ.w BG1VOFS
|80809C| STZ.w BG2HOFS
|80809F| STZ.w BG2HOFS
|8080A2| STZ.w BG2VOFS
|8080A5| STZ.w BG2VOFS
|8080A8| STZ.w BG3HOFS
|8080AB| STZ.w BG3HOFS
|8080AE| STZ.w BG3VOFS
|8080B1| STZ.w BG3VOFS
|8080B4| STZ.w BG4HOFS
|8080B7| STZ.w BG4HOFS
|8080BA| STZ.w BG4VOFS
|8080BD| STZ.w BG4VOFS
|8080C0| STZ.w VMAIN
|8080C3| STZ.w M7SEL
|8080C6| STZ.b $76
|8080C8| STZ.w M7A
|8080CB| STZ.w M7B
|8080CE| STZ.w M7C
|8080D1| STZ.w M7D
|8080D4| STZ.w M7X
|8080D7| STZ.w M7Y
|8080DA| LDA.b #$00
|8080DC| STA.w W12SEL
|8080DF| STA.b $77
|8080E1| LDA.b #$00
|8080E3| STA.w W34SEL
|8080E6| STA.b $78
|8080E8| STZ.w WOBJSEL
|8080EB| STZ.b $79
|8080ED| LDA.b #$00
|8080EF| STA.w WINDOW1L
|8080F2| STA.b $7A
|8080F4| LDA.b #$F8
|8080F6| STA.w WINDOW1R
|8080F9| STA.b $7B
|8080FB| STZ.w WINDOW2L
|8080FE| STZ.b $7C
|808100| STZ.w WINDOW2R
|808103| STZ.b $7D
|808105| STZ.w WBGLOG
|808108| STZ.b $7E
|80810A| STZ.w WOBJLOG
|80810D| STZ.b $7F
|80810F| LDA.b #$11
|808111| STA.w TM
|808114| STA.b $80
|808116| STA.w TMW
|808119| STA.b $82
|80811B| LDA.b #$02
|80811D| STA.w TS
|808120| STA.b $81
|808122| STA.w TSW
|808125| STA.b $83
|808127| LDA.b #$02
|808129| STA.w CGWSEL
|80812C| STA.b $84
|80812E| LDA.b #$00
|808130| STA.w CGADSUB
|808133| STA.b $85
|808135| LDA.b #$E0
|808137| STA.w COLDATA
|80813A| LDA.b #$E0
|80813C| STA.w COLDATA
|80813F| STZ.b $86
|808141| LDA.b #$80
|808143| STA.w COLDATA
|808146| STA.b $87
|808148| LDA.b #$42
|80814A| STA.w COLDATA
|80814D| STA.b $88
|80814F| LDA.b #$43
|808151| STA.w COLDATA
|808154| STA.b $89
|808156| LDA.b #$00
|808158| STA.w SETINI
|80815B| STA.b $8A
|80815D| RTS

;===================================================================================================

NMI_UpdateRegisters:
|80815E| PHP
|80815F| PHB
|808160| PHK
|808161| PLB
|808162| SEP #$20
|808164| LDA.b $6A
|808166| STA.w INIDISP
|808169| LDA.b $6B
|80816B| STA.w OBSEL
|80816E| LDA.b $6E
|808170| STA.w BGMODE
|808173| AND.b #$07
|808175| CMP.b #$07
|808177| BNE .not_mode_7

|808179| LDA.b $8F
|80817B| STA.w M7A
|80817E| LDA.b $90
|808180| STA.w M7A
|808183| LDA.b $91
|808185| STA.w M7B
|808188| LDA.b $92
|80818A| STA.w M7B
|80818D| LDA.b $93
|80818F| STA.w M7C
|808192| LDA.b $94
|808194| STA.w M7C
|808197| LDA.b $95
|808199| STA.w M7D
|80819C| LDA.b $96
|80819E| STA.w M7D
|8081A1| LDA.b $8B
|8081A3| STA.w M7X
|8081A6| LDA.b $8C
|8081A8| STA.w M7X
|8081AB| LDA.b $8D
|8081AD| STA.w M7Y
|8081B0| LDA.b $8E
|8081B2| STA.w M7Y

.not_mode_7
|8081B5| LDA.b $6F
|8081B7| STA.w MOSAIC
|8081BA| LDA.b $70
|8081BC| STA.w BG1SC
|8081BF| LDA.b $71
|8081C1| STA.w BG2SC
|8081C4| LDA.b $72
|8081C6| STA.w BG3SC
|8081C9| LDA.b $73
|8081CB| STA.w BG4SC
|8081CE| LDA.b $74
|8081D0| STA.w BG12NBA
|8081D3| LDA.b $75
|8081D5| STA.w BG34NBA
|8081D8| LDA.b $76
|8081DA| STA.w M7SEL
|8081DD| LDA.b $77
|8081DF| STA.w W12SEL
|8081E2| LDA.b $78
|8081E4| STA.w W34SEL
|8081E7| LDA.b $79
|8081E9| STA.w WOBJSEL
|8081EC| LDA.b $7A
|8081EE| STA.w WINDOW1L
|8081F1| LDA.b $7B
|8081F3| STA.w WINDOW1R
|8081F6| LDA.b $7C
|8081F8| STA.w WINDOW2L
|8081FB| LDA.b $7D
|8081FD| STA.w WINDOW2R
|808200| LDA.b $7E
|808202| STA.w WBGLOG
|808205| LDA.b $7F
|808207| STA.w WOBJLOG
|80820A| LDA.b $80
|80820C| STA.w TM
|80820F| LDA.b $82
|808211| STA.w TMW
|808214| LDA.b $81
|808216| STA.w TS
|808219| LDA.b $83
|80821B| STA.w TSW
|80821E| LDA.b $84
|808220| STA.w CGWSEL
|808223| LDA.b $85
|808225| STA.w CGADSUB
|808228| LDA.b $86
|80822A| STA.w COLDATA
|80822D| LDA.b $8A
|80822F| STA.w SETINI
|808232| LDA.b $E3
|808234| STA.w BG1HOFS
|808237| LDA.b $E4
|808239| STA.w BG1HOFS
|80823C| LDA.b $E5
|80823E| STA.w BG1VOFS
|808241| LDA.b $E6
|808243| STA.w BG1VOFS
|808246| LDA.b $E7
|808248| STA.w BG2HOFS
|80824B| LDA.b $E8
|80824D| STA.w BG2HOFS
|808250| LDA.b $E9
|808252| STA.w BG2VOFS
|808255| LDA.b $EA
|808257| STA.w BG2VOFS
|80825A| LDA.b $EB
|80825C| STA.w BG3HOFS
|80825F| LDA.b $EC
|808261| STA.w BG3HOFS
|808264| LDA.b $ED
|808266| STA.w BG3VOFS
|808269| LDA.b $EE
|80826B| STA.w BG3VOFS
|80826E| LDA.b $EF
|808270| STA.w BG4HOFS
|808273| LDA.b $F0
|808275| STA.w BG4HOFS
|808278| LDA.b $F1
|80827A| STA.w BG4VOFS
|80827D| LDA.b $F2
|80827F| STA.w BG4VOFS
|808282| PLB
|808283| PLP
|808284| RTL

;===================================================================================================

IncrementalRandom:
|808285| INC.w $0630

|808288| LDA.w $0631
|80828B| CLC
|80828C| ADC.b #$03
|80828E| STA.w $0631

|808291| RTL

;===================================================================================================
; TODO RNG?
CODE_808292:
|808292| PHP
|808293| PHB
|808294| PHK
|808295| PLB
|808296| SEP #$30
|808298| INC.w $0632
|80829B| LDA.w $0632
|80829E| CMP.b #$37
|8082A0| BCC CODE_8082AA

|8082A2| JSR ROUTINE_8082F9
|8082A5| LDA.b #$00
|8082A7| STA.w $0632

CODE_8082AA:
|8082AA| TAY
|8082AB| LDA.w $0633,Y
|8082AE| PLB
|8082AF| PLP
|8082B0| RTL

;===================================================================================================

ROUTINE_8082B1:
|8082B1| PHP
|8082B2| PHB
|8082B3| PHK
|8082B4| PLB
|8082B5| SEP #$30
|8082B7| LDA.w $0630
|8082BA| AND.b #$1F
|8082BC| STA.b $12
|8082BE| STA.w $0669
|8082C1| LDA.b #$01
|8082C3| STA.b $14
|8082C5| LDY.b #$14
|8082C7| LDX.b #$36

CODE_8082C9:
|8082C9| LDA.b $14
|8082CB| STA.w $0633,Y
|8082CE| LDA.b $12
|8082D0| SEC
|8082D1| SBC.b $14
|8082D3| BPL CODE_8082D8

|8082D5| CLC
|8082D6| ADC.b #$B4

CODE_8082D8:
|8082D8| STA.b $14
|8082DA| LDA.w $0633,Y
|8082DD| STA.b $12
|8082DF| TYA
|8082E0| CLC
|8082E1| ADC.b #$15
|8082E3| CMP.b #$37
|8082E5| BCC CODE_8082E9

|8082E7| SBC.b #$37

CODE_8082E9:
|8082E9| TAY
|8082EA| DEX
|8082EB| BNE CODE_8082C9

|8082ED| JSR ROUTINE_8082F9
|8082F0| JSR ROUTINE_8082F9
|8082F3| JSR ROUTINE_8082F9
|8082F6| PLB
|8082F7| PLP
|8082F8| RTL

;===================================================================================================

ROUTINE_8082F9:
|8082F9| LDY.b #$00

CODE_8082FB:
|8082FB| TYA
|8082FC| STA.b $12
|8082FE| CMP.b #$18
|808300| BCS CODE_808306

|808302| ADC.b #$1F
|808304| BCC CODE_808308

CODE_808306:
|808306| SBC.b #$18

CODE_808308:
|808308| TAY
|808309| LDA.w $0633,Y
|80830C| STA.b $14
|80830E| LDY.b $12
|808310| LDA.w $0633,Y
|808313| SEC
|808314| SBC.b $14
|808316| BCS CODE_80831A

|808318| ADC.b #$B4

CODE_80831A:
|80831A| STA.w $0633,Y
|80831D| INY
|80831E| CPY.b #$37
|808320| BNE CODE_8082FB

|808322| RTS

;===================================================================================================

WaitForNMI:
|808323| PHP

|808324| PHB
|808325| PHK
|808326| PLB

|808327| SEP #$30

|808329| LDA.b #$01
|80832B| STA.b $DD

.wait
|80832D| LDA.b $DD
|80832F| BNE .wait

|808331| PLB
|808332| PLP

|808333| RTL

;===================================================================================================

EnableNMI_808334:
|808334| PHP

|808335| PHB
|808336| PHK
|808337| PLB

|808338| SEP #$20

|80833A| LDA.b $97
|80833C| ORA.b #$80
|80833E| STA.w NMITIMEN
|808341| STA.b $97

|808343| PLB
|808344| PLP
|808345| RTL

;===================================================================================================
; TODO UNUSED ?
;===================================================================================================
ROUTINE_808346:
|808346| PHP
|808347| PHB
|808348| PHK
|808349| PLB
|80834A| SEP #$20
|80834C| LDA.b $97
|80834E| AND.b #$7F
|808350| STA.w NMITIMEN
|808353| STA.b $97
|808355| PLB
|808356| PLP
|808357| RTL

;===================================================================================================

WaitForNMIWithFBlank:
|808358| PHP

|808359| PHB
|80835A| PHK
|80835B| PLB

|80835C| SEP #$20

|80835E| LDA.b $6A
|808360| ORA.b #$80
|808362| STA.b $6A

|808364| JSL WaitForNMI

|808368| PLB
|808369| PLP

|80836A| RTL

;===================================================================================================

WaitForNMIWithoutFBlank:
|80836B| PHP

|80836C| PHB
|80836D| PHK
|80836E| PLB

|80836F| SEP #$20

|808371| LDA.b $6A
|808373| AND.b #$7F
|808375| STA.b $6A

|808377| JSL WaitForNMI

|80837B| PLB
|80837C| PLP

|80837D| RTL

;===================================================================================================
; TODO UNUSED ?
;===================================================================================================
EnableHIRQ:
|80837E| PHP
|80837F| PHB
|808380| PHK
|808381| PLB
|808382| SEP #$20
|808384| LDA.b $97
|808386| ORA.b #$10
|808388| STA.b $97
|80838A| STA.w NMITIMEN
|80838D| PLB
|80838E| PLP
|80838F| RTL

;===================================================================================================
; TODO UNUSED ?
;===================================================================================================
DisableHIRQ:
|808390| PHP
|808391| PHB
|808392| PHK
|808393| PLB
|808394| SEP #$20
|808396| LDA.b $97
|808398| AND.b #$EF
|80839A| STA.w NMITIMEN
|80839D| STA.b $97
|80839F| PLB
|8083A0| PLP
|8083A1| RTL

;===================================================================================================
; TODO UNUSED ?
;===================================================================================================
EnableVIRQ:
|8083A2| PHP
|8083A3| PHB
|8083A4| PHK
|8083A5| PLB
|8083A6| SEP #$20
|8083A8| LDA.b $97
|8083AA| ORA.b #$20
|8083AC| STA.w NMITIMEN
|8083AF| STA.b $97
|8083B1| PLB
|8083B2| PLP
|8083B3| RTL

;===================================================================================================
; TODO UNUSED ?
;===================================================================================================
DisableVIRQ:
|8083B4| PHP
|8083B5| PHB
|8083B6| PHK
|8083B7| PLB
|8083B8| SEP #$20
|8083BA| LDA.b $97
|8083BC| AND.b #$DF
|8083BE| STA.w NMITIMEN
|8083C1| STA.b $97
|8083C3| PLB
|8083C4| PLP
|8083C5| RTL

;===================================================================================================

NMI_TransferOAM:
|8083C6| LDA.b #$00
|8083C8| STA.w DMA0MODE
|8083CB| LDA.b #OAMDATA
|8083CD| STA.w DMA0PORT
|8083D0| LDA.b #$10
|8083D2| STA.w DMA0ADDR
|8083D5| LDA.b #$02
|8083D7| STA.w DMA0ADDRH
|8083DA| LDA.b #$00
|8083DC| STA.w DMA0ADDRB
|8083DF| LDA.b #$20
|8083E1| STA.w DMA0SIZE
|8083E4| LDA.b #$02
|8083E6| STA.w DMA0SIZEH
|8083E9| LDA.b #$01
|8083EB| STA.w MDMAEN
|8083EE| LDA.b $6D
|8083F0| STA.w OAMADDRH
|8083F3| LDA.b $6C
|8083F5| STA.w OAMADDR

;---------------------------------------------------------------------------------------------------

#EXIT_8083F8:
|8083F8| RTL

;===================================================================================================

ROUTINE_8083F9:
|8083F9| SEP #$30
|8083FB| LDA.w $0200
|8083FE| BEQ EXIT_8083F8

|808400| LDX.b #$01
|808402| LDY.b #$40
|808404| STZ.w $0200
|808407| STX.b $01
|808409| STY.b $00
|80840B| REP #$10
|80840D| LDY.w #$0000

CODE_808410:
|808410| LDA.b ($00),Y
|808412| BEQ CODE_80846E

|808414| STA.b $03
|808416| INY
|808417| LDA.b ($00),Y
|808419| STA.w DMA1ADDR
|80841C| INY
|80841D| LDA.b ($00),Y
|80841F| STA.w DMA1ADDRH
|808422| INY
|808423| LDA.b ($00),Y
|808425| STA.w DMA1ADDRB
|808428| INY
|808429| LDA.b ($00),Y
|80842B| STA.w DMA1SIZE
|80842E| INY
|80842F| LDA.b ($00),Y
|808431| STA.w DMA1SIZEH
|808434| INY
|808435| LDA.b $03
|808437| AND.b #$01
|808439| BEQ CODE_80844B

|80843B| STZ.w DMA1MODE
|80843E| LDA.b #CGDATA
|808440| STA.w DMA1PORT
|808443| LDA.b ($00),Y
|808445| INY
|808446| STA.w CGADD
|808449| BRA CODE_808467

CODE_80844B:
|80844B| LDA.b #$01
|80844D| STA.w DMA1MODE
|808450| LDA.b #VMDATA
|808452| STA.w DMA1PORT
|808455| LDA.b ($00),Y
|808457| INY
|808458| STA.w VMAIN
|80845B| LDA.b ($00),Y
|80845D| INY
|80845E| STA.w VMADDR
|808461| LDA.b ($00),Y
|808463| INY
|808464| STA.w VMADDRH

CODE_808467:
|808467| LDA.b #$02
|808469| STA.w MDMAEN
|80846C| BRA CODE_808410

CODE_80846E:
|80846E| SEP #$10
|808470| RTL

;===================================================================================================

ROUTINE_808471:
|808471| SEP #$30
|808473| LDA.w $0202
|808476| BEQ CODE_8084BF

|808478| LDX.b #$01
|80847A| LDY.b #$C0
|80847C| STZ.w $0202
|80847F| STX.b $01
|808481| STY.b $00
|808483| REP #$10
|808485| LDY.w #$0000

CODE_808488:
|808488| LDA.b ($00),Y
|80848A| BEQ CODE_8084BF

|80848C| INY
|80848D| LDA.b ($00),Y
|80848F| STA.w DMA7ADDR
|808492| STA.w DMA7SIZE
|808495| INY
|808496| LDA.b ($00),Y
|808498| STA.w DMA7ADDRH
|80849B| STA.w DMA7SIZEH
|80849E| INY
|80849F| LDA.b ($00),Y
|8084A1| STA.w DMA7ADDRB
|8084A4| STA.w DASB7
|8084A7| INY
|8084A8| LDA.b ($00),Y
|8084AA| STA.w DMA7MODE
|8084AD| INY
|8084AE| LDA.b ($00),Y
|8084B0| STA.w DMA7PORT
|8084B3| INY
|8084B4| LDA.b $9C
|8084B6| ORA.b #$80
|8084B8| STA.b $9C
|8084BA| STA.w HDMAEN
|8084BD| BRA CODE_808488

CODE_8084BF:
|8084BF| SEP #$10
|8084C1| RTL

;===================================================================================================

ReadController:
|8084C2| LDA.w HVBJOY
|8084C5| AND.b #$01
|8084C7| BNE ReadController

|8084C9| REP #$20
|8084CB| LDX.b #$06

CODE_8084CD:
|8084CD| LDA.b $A0
|8084CF| AND.w #$00FF
|8084D2| BEQ CODE_8084D7

|8084D4| LDA.w JOY1L,X

CODE_8084D7:
|8084D7| STA.b $A5,X

|8084D9| EOR.b $BD,X
|8084DB| AND.b $A5,X
|8084DD| STA.b $AD,X
|8084DF| STA.b $B5,X

|8084E1| LDA.b $A5,X
|8084E3| BEQ CODE_8084F7

|8084E5| CMP.b $BD,X
|8084E7| BNE CODE_8084F7

|8084E9| DEC.b $D5,X
|8084EB| BNE CODE_8084FB

|8084ED| LDA.b $A5,X
|8084EF| STA.b $B5,X
|8084F1| LDA.b $A3
|8084F3| STA.b $D5,X
|8084F5| BRA CODE_8084FB

CODE_8084F7:
|8084F7| LDA.b $A1
|8084F9| STA.b $D5,X

CODE_8084FB:
|8084FB| LDA.b $A5,X
|8084FD| STA.b $BD,X
|8084FF| DEX
|808500| DEX
|808501| BPL CODE_8084CD

|808503| SEP #$20
|808505| RTL

;===================================================================================================

ClearOAMProbably_808506:
|808506| PHP

|808507| PHB
|808508| PHK
|808509| PLB

|80850A| REP #$30

|80850C| LDY.w #$01FE
|80850F| LDA.w #$F400

.next
|808512| STA.w $0210,Y

|808515| DEY
|808516| DEY
|808517| BPL .next

|808519| SEP #$10
|80851B| REP #$20

|80851D| LDX.b #$1E

.next_sx
|80851F| STZ.w $0410,X

|808522| DEX
|808523| DEX
|808524| BPL .next_sx

|808526| STZ.b $46

|808528| PLB
|808529| PLP

|80852A| RTL

;===================================================================================================

; TODO are any of these ever used
ROUTINE_80852B:
|80852B| PHP

|80852C| PHB
|80852D| PHK
|80852E| PLB

|80852F| SEP #$20
|808531| REP #$10

.next
|808533| STA.l $000000,X

|808537| INX

|808538| DEY
|808539| BNE .next

|80853B| PLB
|80853C| PLP

|80853D| RTL

;===================================================================================================

ROUTINE_80853E:
|80853E| PHP

|80853F| PHB
|808540| PHK
|808541| PLB

|808542| REP #$30

.next
|808544| STA.l $000000,X

|808548| INX
|808549| INX

|80854A| DEY
|80854B| DEY
|80854C| BNE .next

|80854E| PLB
|80854F| PLP

|808550| RTL

;===================================================================================================

ROUTINE_808551:
|808551| PHP

|808552| PHB
|808553| PHK
|808554| PLB

|808555| SEP #$30

|808557| LDA.b #$0F
|808559| STA.w $0673

CODE_80855C:
|80855C| LDA.b #$01
|80855E| STA.w $0672
|808561| LDA.b $6A
|808563| CLC
|808564| ADC.b #$01
|808566| BIT.b #$0F
|808568| BEQ CODE_80856C

|80856A| STA.b $6A

CODE_80856C:
|80856C| JSL WaitForNMI
|808570| DEC.w $0672
|808573| BNE CODE_80856C

|808575| DEC.w $0673
|808578| BNE CODE_80855C

|80857A| PLB
|80857B| PLP
|80857C| RTL

;===================================================================================================

ROUTINE_80857D:
|80857D| PHP
|80857E| PHB
|80857F| PHK
|808580| PLB
|808581| SEP #$30
|808583| LDA.b $6A
|808585| AND.b #$0F
|808587| BEQ CODE_8085A7

|808589| STA.w $0673

CODE_80858C:
|80858C| LDA.b #$01
|80858E| STA.w $0672
|808591| LDA.b $6A
|808593| BIT.b #$0F
|808595| BEQ CODE_808599

|808597| DEC.b $6A

CODE_808599:
|808599| JSL WaitForNMI
|80859D| DEC.w $0672
|8085A0| BNE CODE_808599

|8085A2| DEC.w $0673
|8085A5| BNE CODE_80858C

CODE_8085A7:
|8085A7| PLB
|8085A8| PLP
|8085A9| RTL

;===================================================================================================

ROUTINE_8085AA:
|8085AA| PHP
|8085AB| PHB
|8085AC| PHK
|8085AD| PLB
|8085AE| SEP #$30
|8085B0| LDA.b #$0F
|8085B2| STA.w $0673
|8085B5| LDA.b $6F
|8085B7| AND.b #$F0
|8085B9| ORA.b #$07
|8085BB| STA.b $6F

CODE_8085BD:
|8085BD| LDA.b #$01
|8085BF| STA.w $0672
|8085C2| LDA.b $6F
|8085C4| BIT.b #$F0
|8085C6| BEQ CODE_8085CD

|8085C8| SEC
|8085C9| SBC.b #$10
|8085CB| STA.b $6F

CODE_8085CD:
|8085CD| LDA.b $6A
|8085CF| CLC
|8085D0| ADC.b #$01
|8085D2| BIT.b #$0F
|8085D4| BEQ CODE_8085D8

|8085D6| STA.b $6A

CODE_8085D8:
|8085D8| JSL WaitForNMI
|8085DC| DEC.w $0672
|8085DF| BNE CODE_8085D8

|8085E1| DEC.w $0673
|8085E4| BNE CODE_8085BD

|8085E6| PLB
|8085E7| PLP
|8085E8| RTL

;===================================================================================================

ROUTINE_8085E9:
|8085E9| PHP
|8085EA| PHB
|8085EB| PHK
|8085EC| PLB
|8085ED| SEP #$30
|8085EF| LDA.b #$0F
|8085F1| STA.w $0673
|8085F4| LDA.b $6F
|8085F6| AND.b #$F0
|8085F8| ORA.b #$02
|8085FA| STA.b $6F

CODE_8085FC:
|8085FC| LDA.b #$02
|8085FE| STA.w $0672
|808601| LDA.b $6F
|808603| BIT.b #$F0
|808605| BEQ CODE_80860C

|808607| SEC
|808608| SBC.b #$10
|80860A| STA.b $6F

CODE_80860C:
|80860C| LDA.b $6A
|80860E| CLC
|80860F| ADC.b #$01
|808611| BIT.b #$0F
|808613| BEQ CODE_808617

|808615| STA.b $6A

CODE_808617:
|808617| JSL WaitForNMI
|80861B| DEC.w $0672
|80861E| BNE CODE_808617

|808620| DEC.w $0673
|808623| BNE CODE_8085FC

|808625| PLB
|808626| PLP
|808627| RTL

;===================================================================================================

ROUTINE_808628:
|808628| PHP
|808629| PHB
|80862A| PHK
|80862B| PLB
|80862C| SEP #$30
|80862E| LDA.b $6A
|808630| AND.b #$0F
|808632| BEQ CODE_808665

|808634| STA.w $0673
|808637| LDA.b $6F
|808639| AND.b #$F0
|80863B| ORA.b #$07
|80863D| STA.b $6F

CODE_80863F:
|80863F| LDA.b #$01
|808641| STA.w $0672
|808644| LDA.b $6F
|808646| CLC
|808647| ADC.b #$10
|808649| BIT.b #$F0
|80864B| BEQ CODE_80864F

|80864D| STA.b $6F

CODE_80864F:
|80864F| LDA.b $6A
|808651| BIT.b #$0F
|808653| BEQ CODE_808657

|808655| DEC.b $6A

CODE_808657:
|808657| JSL WaitForNMI
|80865B| DEC.w $0672
|80865E| BNE CODE_808657

|808660| DEC.w $0673
|808663| BNE CODE_80863F

CODE_808665:
|808665| PLB
|808666| PLP
|808667| RTL

;===================================================================================================

SomeScreenFade:
|808668| PHP
|808669| PHB
|80866A| PHK
|80866B| PLB
|80866C| SEP #$30
|80866E| LDA.b $6A
|808670| AND.b #$0F
|808672| BEQ CODE_8086A5

|808674| STA.w $0673
|808677| LDA.b $6F
|808679| AND.b #$F0
|80867B| ORA.b #$02
|80867D| STA.b $6F

CODE_80867F:
|80867F| LDA.b #$02
|808681| STA.w $0672
|808684| LDA.b $6F
|808686| CLC
|808687| ADC.b #$10
|808689| BIT.b #$F0
|80868B| BEQ CODE_80868F

|80868D| STA.b $6F

CODE_80868F:
|80868F| LDA.b $6A
|808691| BIT.b #$0F
|808693| BEQ CODE_808697

|808695| DEC.b $6A

CODE_808697:
|808697| JSL WaitForNMI
|80869B| DEC.w $0672
|80869E| BNE CODE_808697

|8086A0| DEC.w $0673
|8086A3| BNE CODE_80867F

CODE_8086A5:
|8086A5| PLB
|8086A6| PLP
|8086A7| RTL

;===================================================================================================
; TODO unused?
;===================================================================================================
ROUTINE_8086A8:
|8086A8| PHP

|8086A9| PHB
|8086AA| PHK
|8086AB| PLB

|8086AC| PHX
|8086AD| PHY
|8086AE| PHA

|8086AF| REP #$20
|8086B1| SEP #$10

|8086B3| LDX.b $36
|8086B5| STX.w WRMPYA

|8086B8| LDX.b $38
|8086BA| STX.w WRMPYB

|8086BD| NOP
|8086BE| NOP
|8086BF| NOP

|8086C0| LDA.w RDMPY
|8086C3| STA.b $3A

|8086C5| LDX.b $37
|8086C7| STX.w WRMPYA

|8086CA| LDX.b $39
|8086CC| STX.w WRMPYB

|8086CF| NOP
|8086D0| NOP
|8086D1| NOP

|8086D2| LDX.w RDMPY
|8086D5| STX.b $3C

|8086D7| LDY.w RDMPYH

|8086DA| LDX.b $37
|8086DC| STX.w WRMPYA

|8086DF| LDX.b $38
|8086E1| STX.w WRMPYB

|8086E4| NOP
|8086E5| NOP

|8086E6| LDA.b $3B
|8086E8| CLC
|8086E9| ADC.w RDMPY
|8086EC| STA.b $3B
|8086EE| BCC CODE_8086F1

|8086F0| INY

CODE_8086F1:
|8086F1| LDX.b $36
|8086F3| STX.w WRMPYA

|8086F6| LDX.b $39
|8086F8| STX.w WRMPYB

|8086FB| NOP
|8086FC| NOP

|8086FD| LDA.b $3B
|8086FF| CLC
|808700| ADC.w RDMPY
|808703| STA.b $3B
|808705| BCC CODE_808708

|808707| INY

CODE_808708:
|808708| STY.b $3D

|80870A| PLA
|80870B| PLY
|80870C| PLX

|80870D| PLB
|80870E| PLP

|80870F| RTL

;===================================================================================================

ROUTINE_808710:
|808710| PHP
|808711| PHB
|808712| PHK
|808713| PLB
|808714| REP #$30
|808716| STZ.b $3E
|808718| STZ.b $40
|80871A| STZ.b $42
|80871C| STZ.b $44
|80871E| LDX.w #$0020

CODE_808721:
|808721| LSR.b $38
|808723| ROR.b $36
|808725| BCC CODE_808734

|808727| LDA.b $3A
|808729| CLC
|80872A| ADC.b $42
|80872C| STA.b $42
|80872E| LDA.b $3C
|808730| ADC.b $44
|808732| STA.b $44

CODE_808734:
|808734| ROR.b $44
|808736| ROR.b $42
|808738| ROR.b $40
|80873A| ROR.b $3E
|80873C| DEX
|80873D| BNE CODE_808721

|80873F| PLB
|808740| PLP
|808741| RTL

;===================================================================================================

ROUTINE_808742:
|808742| PHP
|808743| PHB
|808744| PHK
|808745| PLB
|808746| REP #$30
|808748| STZ.b $36
|80874A| LDA.b $3E
|80874C| BNE CODE_808752

|80874E| STZ.b $3C
|808750| BRA CODE_80876A

CODE_808752:
|808752| LDX.w #$0011
|808755| CLC

CODE_808756:
|808756| ROL.b $3C
|808758| DEX
|808759| BEQ CODE_80876A

|80875B| ROL.b $36
|80875D| LDA.b $36
|80875F| BEQ CODE_808756

|808761| SEC
|808762| SBC.b $3E
|808764| BCC CODE_808756

|808766| STA.b $36
|808768| BRA CODE_808756

CODE_80876A:
|80876A| PLB
|80876B| PLP
|80876C| RTL

;===================================================================================================

ROUTINE_80876D:
|80876D| PHP
|80876E| PHB
|80876F| PHK
|808770| PLB
|808771| REP #$30
|808773| STZ.b $38
|808775| STZ.b $36
|808777| LDA.b $40
|808779| ORA.b $3E
|80877B| BNE CODE_808783

|80877D| STZ.b $3C
|80877F| STZ.b $3A
|808781| BRA CODE_8087AA

CODE_808783:
|808783| LDX.w #$0021
|808786| CLC

CODE_808787:
|808787| ROL.b $3A
|808789| ROL.b $3C
|80878B| DEX
|80878C| BEQ CODE_8087AA

|80878E| ROL.b $36
|808790| ROL.b $38
|808792| LDA.b $38
|808794| ORA.b $36
|808796| BEQ CODE_808787

|808798| LDA.b $36
|80879A| SEC
|80879B| SBC.b $3E
|80879D| TAY
|80879E| LDA.b $38
|8087A0| SBC.b $40
|8087A2| BCC CODE_808787

|8087A4| STA.b $38
|8087A6| STY.b $36
|8087A8| BRA CODE_808787

CODE_8087AA:
|8087AA| PLB
|8087AB| PLP
|8087AC| RTL

;===================================================================================================

ROUTINE_8087AD:
|8087AD| PHP
|8087AE| PHB
|8087AF| PHK
|8087B0| PLB
|8087B1| SEP #$30
|8087B3| LDA.w $066F
|8087B6| BEQ CODE_8087BE

|8087B8| JSL ROUTINE_8087D5
|8087BC| BRA CODE_8087D2

CODE_8087BE:
|8087BE| LDA.w $0670
|8087C1| BEQ CODE_8087C9

|8087C3| JSL ROUTINE_808855
|8087C7| BRA CODE_8087D2

CODE_8087C9:
|8087C9| LDA.w $0671
|8087CC| BEQ CODE_8087D2

|8087CE| JSL ROUTINE_8088D5

CODE_8087D2:
|8087D2| PLB
|8087D3| PLP
|8087D4| RTL

;===================================================================================================

ROUTINE_8087D5:
|8087D5| PHP
|8087D6| PHB
|8087D7| PHK
|8087D8| PLB

|8087D9| REP #$30

|8087DB| LDA.w #(UNREACH_808831>>8)&$FF00
|8087DE| STA.b $01

|8087E0| LDA.w #UNREACH_808831
|8087E3| STA.b $00

|8087E5| JSL SomeDMAThing_808915

|8087E9| PLB
|8087EA| PLP
|8087EB| RTL

;===================================================================================================

ROUTINE_8087EC:
|8087EC| PHP
|8087ED| PHB
|8087EE| PHK
|8087EF| PLB
|8087F0| REP #$30
|8087F2| LDA.w #(UNREACH_80883A>>8)&$FF00
|8087F5| STA.b $01
|8087F7| LDA.w #UNREACH_80883A
|8087FA| STA.b $00
|8087FC| JSL SomeDMAThing_808915
|808800| PLB
|808801| PLP
|808802| RTL

;===================================================================================================

ROUTINE_808803:
|808803| PHP
|808804| PHB
|808805| PHK
|808806| PLB
|808807| REP #$30
|808809| LDA.w #(UNREACH_808843>>8)&$FF00
|80880C| STA.b $01
|80880E| LDA.w #UNREACH_808843
|808811| STA.b $00
|808813| JSL SomeDMAThing_808915
|808817| PLB
|808818| PLP
|808819| RTL

;===================================================================================================

ROUTINE_80881A:
|80881A| PHP
|80881B| PHB
|80881C| PHK
|80881D| PLB
|80881E| REP #$30
|808820| LDA.w #(UNREACH_80884C>>8)&$FF00
|808823| STA.b $01
|808825| LDA.w #UNREACH_80884C
|808828| STA.b $00
|80882A| JSL SomeDMAThing_808915
|80882E| PLB
|80882F| PLP
|808830| RTL

;===================================================================================================

UNREACH_808831:
|808831| db $02,$00,$20,$7F,$00,$08,$80,$00
|808839| db $00

UNREACH_80883A:
|80883A| db $02,$00,$20,$7F,$00,$08,$80
|808841| db $00,$18

UNREACH_808843:
|808843| db $02,$00,$20,$7F,$00,$10
|808849| db $80,$00,$00

UNREACH_80884C:
|80884C| db $02,$00,$20,$7F,$00
|808851| db $10,$80,$00,$18

;===================================================================================================

ROUTINE_808855:
|808855| PHP
|808856| PHB
|808857| PHK
|808858| PLB
|808859| REP #$30
|80885B| LDA.w #$8000
|80885E| STA.b $01
|808860| LDA.w #UNREACH_8088B1
|808863| STA.b $00
|808865| JSL SomeDMAThing_808915
|808869| PLB
|80886A| PLP
|80886B| RTL

;===================================================================================================

ROUTINE_80886C:
|80886C| PHP
|80886D| PHB
|80886E| PHK
|80886F| PLB
|808870| REP #$30
|808872| LDA.w #$8000
|808875| STA.b $01
|808877| LDA.w #UNREACH_8088BA
|80887A| STA.b $00
|80887C| JSL SomeDMAThing_808915
|808880| PLB
|808881| PLP
|808882| RTL

;===================================================================================================

ROUTINE_808883:
|808883| PHP
|808884| PHB
|808885| PHK
|808886| PLB
|808887| REP #$30
|808889| LDA.w #$8000
|80888C| STA.b $01
|80888E| LDA.w #UNREACH_8088C3
|808891| STA.b $00
|808893| JSL SomeDMAThing_808915
|808897| PLB
|808898| PLP
|808899| RTL

;===================================================================================================

ROUTINE_80889A:
|80889A| PHP
|80889B| PHB
|80889C| PHK
|80889D| PLB
|80889E| REP #$30
|8088A0| LDA.w #$8000
|8088A3| STA.b $01
|8088A5| LDA.w #UNREACH_8088CC
|8088A8| STA.b $00
|8088AA| JSL SomeDMAThing_808915
|8088AE| PLB
|8088AF| PLP
|8088B0| RTL

;---------------------------------------------------------------------------------------------------

UNREACH_8088B1:
|8088B1| db $02,$00,$30,$7F,$00,$08,$80,$00
|8088B9| db $08

UNREACH_8088BA:
|8088BA| db $02,$00,$30,$7F,$00,$08,$80
|8088C1| db $00,$68

UNREACH_8088C3:
|8088C3| db $02,$00,$30,$7F,$00,$10
|8088C9| db $80,$00,$08

UNREACH_8088CC:
|8088CC| db $02,$00,$30,$7F,$00
|8088D1| db $10,$80,$00,$68

;===================================================================================================

ROUTINE_8088D5:
|8088D5| PHP
|8088D6| PHB
|8088D7| PHK
|8088D8| PLB
|8088D9| REP #$30
|8088DB| LDA.w #$8000
|8088DE| STA.b $01
|8088E0| LDA.w #UNREACH_808903
|8088E3| STA.b $00
|8088E5| JSL SomeDMAThing_808915
|8088E9| PLB
|8088EA| PLP
|8088EB| RTL

;===================================================================================================

ROUTINE_8088EC:
|8088EC| PHP
|8088ED| PHB
|8088EE| PHK
|8088EF| PLB
|8088F0| REP #$30
|8088F2| LDA.w #$8000
|8088F5| STA.b $01
|8088F7| LDA.w #UNREACH_80890C
|8088FA| STA.b $00
|8088FC| JSL SomeDMAThing_808915
|808900| PLB
|808901| PLP
|808902| RTL

;===================================================================================================

UNREACH_808903:
|808903| db $02,$00,$40,$7F,$00,$08,$80,$00
|80890B| db $78

UNREACH_80890C:
|80890C| db $02,$00,$40,$7F,$00,$10,$80
|808913| db $00,$78

;===================================================================================================
; TODO seems DMA related?
SomeDMAThing_808915:
|808915| PHP

|808916| PHB
|808917| PHK
|808918| PLB

|808919| REP #$30

|80891B| LDX.w $0200

|80891E| LDY.w #$0000

; number of bytes to copy
|808921| LDA.w #$0009
|808924| STA.b $12

|808926| LDA.b [$00],Y
|808928| AND.w #$0002
|80892B| BNE .use_nine

|80892D| LDA.w #$0007
|808930| STA.b $12

.use_nine
|808932| SEP #$20

.copy_next
|808934| LDA.b [$00],Y
|808936| STA.w $0140,X

|808939| INY
|80893A| INX

|80893B| CPY.b $12
|80893D| BCC .copy_next

|80893F| LDA.b #$00
|808941| STA.w $0140,X

|808944| LDA.w $0200
|808947| CLC
|808948| ADC.b $12
|80894A| STA.w $0200

|80894D| LDA.b $6A
|80894F| AND.b #$80
|808951| BEQ .exit

|808953| JSL ROUTINE_8083F9

.exit
|808957| PLB
|808958| PLP

|808959| RTL

;===================================================================================================

ROUTINE_80895A:
|80895A| PHP
|80895B| REP #$30
|80895D| STZ.b $38
|80895F| STZ.b $3A
|808961| STZ.b $3C
|808963| STZ.b $3E
|808965| LDX.w #$FFFF

CODE_808968:
|808968| INX
|808969| LDA.b $36
|80896B| STA.b $38
|80896D| LDA.b $36
|80896F| SEC
|808970| SBC.w #$2710
|808973| STA.b $36
|808975| BCS CODE_808968

|808977| STX.b $3E
|808979| LDA.b $38
|80897B| STA.b $36
|80897D| LDX.w #$FFFF

CODE_808980:
|808980| INX
|808981| LDA.b $36
|808983| STA.b $38
|808985| LDA.b $36
|808987| SEC
|808988| SBC.w #$03E8
|80898B| STA.b $36
|80898D| BCS CODE_808980

|80898F| STX.b $3C
|808991| LDA.b $38
|808993| STA.b $36
|808995| LDX.w #$FFFF

CODE_808998:
|808998| INX
|808999| LDA.b $36
|80899B| STA.b $38
|80899D| LDA.b $36
|80899F| SEC
|8089A0| SBC.w #$0064
|8089A3| STA.b $36
|8089A5| BCS CODE_808998

|8089A7| STX.b $3A
|8089A9| LDX.w #$FFFF

CODE_8089AC:
|8089AC| INX
|8089AD| LDA.b $38
|8089AF| STA.b $36
|8089B1| LDA.b $38
|8089B3| SEC
|8089B4| SBC.w #$000A
|8089B7| STA.b $38
|8089B9| BCS CODE_8089AC

|8089BB| STX.b $38
|8089BD| PLP
|8089BE| RTL

;===================================================================================================

ROUTINE_8089BF:
|8089BF| PHP
|8089C0| SEP #$30
|8089C2| STZ.b $37
|8089C4| STZ.b $39
|8089C6| STZ.b $3B
|8089C8| LDX.b #$FF

.next_a
|8089CA| INX
|8089CB| LDA.b $36
|8089CD| STA.b $38
|8089CF| LDA.b $36
|8089D1| SEC
|8089D2| SBC.b #$64
|8089D4| STA.b $36
|8089D6| BCS .next_a

|8089D8| STX.b $3A
|8089DA| LDX.b #$FF

.next_b
|8089DC| INX
|8089DD| LDA.b $38
|8089DF| STA.b $36
|8089E1| LDA.b $38
|8089E3| SEC
|8089E4| SBC.b #$0A
|8089E6| STA.b $38
|8089E8| BCS .next_b

|8089EA| STX.b $38
|8089EC| PLP
|8089ED| RTL

;===================================================================================================

ROUTINE_8089EE:
|8089EE| PHP
|8089EF| REP #$30
|8089F1| LDX.w #$FFFF

CODE_8089F4:
|8089F4| INX
|8089F5| LDA.b $36
|8089F7| STA.b $38
|8089F9| SEC
|8089FA| SBC.w #$8CA0
|8089FD| STA.b $36
|8089FF| BCS CODE_8089F4

|808A01| STX.b $40
|808A03| LDX.w #$FFFF

CODE_808A06:
|808A06| INX
|808A07| LDA.b $38
|808A09| STA.b $36
|808A0B| SEC
|808A0C| SBC.w #$0E10
|808A0F| STA.b $38
|808A11| BCS CODE_808A06

|808A13| STX.b $3E
|808A15| LDX.w #$FFFF

CODE_808A18:
|808A18| INX
|808A19| LDA.b $36
|808A1B| STA.b $38
|808A1D| SEC
|808A1E| SBC.w #$0258
|808A21| STA.b $36
|808A23| BCS CODE_808A18

|808A25| STX.b $3C
|808A27| LDX.w #$FFFF

CODE_808A2A:
|808A2A| INX
|808A2B| LDA.b $38
|808A2D| STA.b $36
|808A2F| SEC
|808A30| SBC.w #$003C
|808A33| STA.b $38
|808A35| BCS CODE_808A2A

|808A37| STX.b $3A
|808A39| LDX.w #$FFFF

CODE_808A3C:
|808A3C| INX
|808A3D| LDA.b $36
|808A3F| TAY
|808A40| SEC
|808A41| SBC.w #$000A
|808A44| STA.b $36
|808A46| BCS CODE_808A3C

|808A48| STX.b $38
|808A4A| STY.b $36
|808A4C| PLP
|808A4D| RTL

;===================================================================================================

ROUTINE_808A4E:
|808A4E| PHP
|808A4F| REP #$20
|808A51| LDA.b $12
|808A53| STA.b $3C
|808A55| LDA.w #$0064
|808A58| STA.b $3E
|808A5A| JSL ROUTINE_808742
|808A5E| SEP #$20
|808A60| LDA.b $3C
|808A62| STA.w $06A0
|808A65| REP #$20
|808A67| LDA.b $36
|808A69| STA.b $3C
|808A6B| LDA.w #$000A
|808A6E| STA.b $3E
|808A70| JSL ROUTINE_808742
|808A74| SEP #$20
|808A76| LDA.b $3C
|808A78| STA.w $06A1
|808A7B| LDA.b $36
|808A7D| STA.w $06A2
|808A80| SEP #$30
|808A82| LDX.b #$00

CODE_808A84:
|808A84| LDA.w $06A0,X
|808A87| BNE CODE_808A93

|808A89| LDA.b #$0A
|808A8B| STA.w $06A0,X
|808A8E| INX
|808A8F| CPX.b #$02
|808A91| BNE CODE_808A84

CODE_808A93:
|808A93| PLP
|808A94| RTL

;===================================================================================================
; TODO unused?
;===================================================================================================
ROUTINE_808A95:
|808A95| LDA $02,S
|808A98| STA.b $5D

|808A99| LDA $01,S
|808A9B| STA.b $5C

|808A9D| CLC
|808A9E| ADC.w #$0003
|808AA1| STA.b $01,S

|808AA3| LDY.w #$0001

|808AA6| LDA.b [$5C],Y
|808AA8| STA.b $64

|808AAA| INY
|808AAB| LDA.b [$5C],Y
|808AAD| STA.b $65

;---------------------------------------------------------------------------------------------------

DecompressToWRAM:
|808AAF| PHP
|808AB0| PHB

|808AB1| SEP #$20
|808AB3| REP #$10

|808AB5| LDA.b $61
|808AB7| PHA
|808AB8| PLB

|808AB9| STZ.b $69

|808ABB| LDY.w #$0000

;---------------------------------------------------------------------------------------------------

.next_command
|808ABE| PHX

|808ABF| LDX.b $5F

|808AC1| LDA.w $0000,X

|808AC4| INX
|808AC5| BNE .no_wrap_a

|808AC7| JSR WrapToNextBank

.no_wrap_a
|808ACA| STX.b $5F

|808ACC| PLX

|808ACD| STA.b $62
|808ACF| CMP.b #$FF
|808AD1| BNE .not_end

|808AD3| PLB
|808AD4| PLP
|808AD5| RTL

;---------------------------------------------------------------------------------------------------

.not_end
|808AD6| AND.b #$E0
|808AD8| CMP.b #$E0
|808ADA| BNE .not_expanded

|808ADC| LDA.b $62
|808ADE| ASL A
|808ADF| ASL A
|808AE0| ASL A
|808AE1| AND.b #$E0
|808AE3| PHA

|808AE4| LDA.b $62
|808AE6| AND.b #$03
|808AE8| XBA

|808AE9| PHX

|808AEA| LDX.b $5F
|808AEC| LDA.w $0000,X

|808AEF| INX
|808AF0| BNE .no_wrap_b

|808AF2| JSR WrapToNextBank

.no_wrap_b
|808AF5| STX.b $5F

|808AF7| PLX
|808AF8| BRA .block_size_set

;---------------------------------------------------------------------------------------------------

.not_expanded
|808AFA| PHA

|808AFB| LDA.b #$00
|808AFD| XBA

|808AFE| LDA.b $62
|808B00| AND.b #$1F

;---------------------------------------------------------------------------------------------------

.block_size_set
|808B02| TAX
|808B03| INX

|808B04| PLA
|808B05| CMP.b #$00
|808B07| BPL .set_a_commands

|808B09| JMP.w .set_b_commands

.set_a_commands
|808B0C| CMP.b #$20
|808B0E| BEQ .repeating_byte

|808B10| CMP.b #$40
|808B12| BEQ .repeating_word

|808B14| CMP.b #$60
|808B16| BEQ .arithmetic_sequence

;---------------------------------------------------------------------------------------------------

.next_raw
|808B18| PHX

|808B19| LDX.b $5F

|808B1B| LDA.w $0000,X

|808B1E| INX
|808B1F| BNE .no_wrap_c

|808B21| JSR WrapToNextBank

.no_wrap_c
|808B24| STX.b $5F

|808B26| PLX

|808B27| STA.b [$64],Y

|808B29| INY

|808B2A| DEX
|808B2B| BNE .next_raw

|808B2D| BEQ .next_command

;---------------------------------------------------------------------------------------------------

.repeating_byte
|808B2F| PHX

|808B30| LDX.b $5F

|808B32| LDA.w $0000,X

|808B35| INX
|808B36| BNE .no_wrap_d

|808B38| JSR WrapToNextBank

.no_wrap_d
|808B3B| STX.b $5F
|808B3D| PLX

.next_repeating_byte
|808B3E| STA.b [$64],Y

|808B40| INY

|808B41| DEX
|808B42| BNE .next_repeating_byte

|808B44| JMP.w .next_command

;---------------------------------------------------------------------------------------------------

.repeating_word
|808B47| PHX

|808B48| LDX.b $5F
|808B4A| LDA.w $0000,X
|808B4D| INX
|808B4E| BNE .no_wrap_e

|808B50| JSR WrapToNextBank

.no_wrap_e
|808B53| STX.b $5F

|808B55| PLX

|808B56| STA.b $62

|808B58| PHX

|808B59| LDX.b $5F

|808B5B| LDA.w $0000,X
|808B5E| INX
|808B5F| BNE .no_wrap_word_e

|808B61| JSR WrapToNextBank

.no_wrap_word_e
|808B64| STX.b $5F

|808B66| PLX

|808B67| STA.b $63

.next_repeating_word
|808B69| LDA.b $62
|808B6B| STA.b [$64],Y

|808B6D| INY
|808B6E| DEX
|808B6F| BEQ .done_repeating_word

|808B71| LDA.b $63
|808B73| STA.b [$64],Y

|808B75| INY
|808B76| DEX
|808B77| BNE .next_repeating_word

.done_repeating_word
|808B79| JMP.w .next_command

;---------------------------------------------------------------------------------------------------

.arithmetic_sequence
|808B7C| PHX

|808B7D| LDX.b $5F
|808B7F| LDA.w $0000,X

|808B82| INX
|808B83| BNE .no_wrap_f

|808B85| JSR WrapToNextBank

.no_wrap_f
|808B88| STX.b $5F

|808B8A| PLX

.next_arithmetic
|808B8B| STA.b [$64],Y

|808B8D| INC A

|808B8E| INY

|808B8F| DEX
|808B90| BNE .next_arithmetic

|808B92| JMP.w .next_command

;---------------------------------------------------------------------------------------------------

.set_b_commands
|808B95| CMP.b #$C0
|808B97| BCS .relative_past_copy

.absolute_past_copy
|808B99| AND.b #$20
|808B9B| STA.b $68

|808B9D| PHX
|808B9E| LDX.b $5F
|808BA0| LDA.w $0000,X
|808BA3| INX
|808BA4| BNE .no_wrap_g

|808BA6| JSR WrapToNextBank

.no_wrap_g
|808BA9| STX.b $5F
|808BAB| PLX
|808BAC| STA.b $62
|808BAE| PHX
|808BAF| LDX.b $5F
|808BB1| LDA.w $0000,X
|808BB4| INX
|808BB5| BNE .no_wrap_h

|808BB7| JSR WrapToNextBank

.no_wrap_h
|808BBA| STX.b $5F
|808BBC| PLX
|808BBD| STA.b $63

;---------------------------------------------------------------------------------------------------

.start_past_copy
|808BBF| SEP #$20

.next_past_copy
|808BC1| PHX
|808BC2| PHY
|808BC3| LDY.b $62
|808BC5| LDA.b [$64],Y
|808BC7| INY
|808BC8| STY.b $62
|808BCA| PLY
|808BCB| LDX.b $68
|808BCD| BEQ .no_byte_flip

|808BCF| EOR.b #$FF

.no_byte_flip
|808BD1| STA.b [$64],Y
|808BD3| INY
|808BD4| PLX
|808BD5| DEX
|808BD6| BNE .next_past_copy

|808BD8| JMP.w .next_command

;---------------------------------------------------------------------------------------------------

.relative_past_copy
; DUMB SO DUMB
; This copy past relative flipped cannot be used with the shorthand size format
|808BDB| AND.b #$20
|808BDD| STA.b $68

|808BDF| PHX

|808BE0| LDX.b $5F

|808BE2| LDA.w $0000,X

|808BE5| INX
|808BE6| BNE .no_wrap_i

|808BE8| JSR WrapToNextBank

.no_wrap_i
|808BEB| STX.b $5F
|808BED| PLX
|808BEE| STA.b $62
|808BF0| STZ.b $63
|808BF2| REP #$20
|808BF4| TYA
|808BF5| SEC
|808BF6| SBC.b $62
|808BF8| STA.b $62
|808BFA| BRA .start_past_copy

;===================================================================================================

WrapToNextBank:
|808BFC| LDX.w #$8000

|808BFF| PHA
|808C00| PHB

|808C01| PLA
|808C02| INC A
|808C03| PHA
|808C04| PLB

|808C05| PLA
|808C06| RTS

;===================================================================================================

DecompressToVRAM:
|808C07| PHP
|808C08| PHB

|808C09| SEP #$20
|808C0B| REP #$10

|808C0D| LDA.b $61
|808C0F| PHA
|808C10| PLB

|808C11| STZ.b $69

|808C13| LDY.b $64

.next_command
|808C15| PHX

|808C16| LDX.b $5F
|808C18| LDA.w $0000,X

|808C1B| INX
|808C1C| BNE .no_wrap_a

|808C1E| JSR WrapToNextBank

.no_wrap_a
|808C21| STX.b $5F
|808C23| PLX
|808C24| STA.b $62
|808C26| CMP.b #$FF
|808C28| BNE .not_end

|808C2A| PLB
|808C2B| PLP
|808C2C| RTL

.not_end
|808C2D| AND.b #$E0
|808C2F| CMP.b #$E0
|808C31| BNE .not_expanded

|808C33| LDA.b $62
|808C35| ASL A
|808C36| ASL A
|808C37| ASL A
|808C38| AND.b #$E0
|808C3A| PHA
|808C3B| LDA.b $62
|808C3D| AND.b #$03
|808C3F| XBA
|808C40| PHX
|808C41| LDX.b $5F
|808C43| LDA.w $0000,X
|808C46| INX
|808C47| BNE .no_wrap_b

|808C49| JSR WrapToNextBank

.no_wrap_b
|808C4C| STX.b $5F
|808C4E| PLX
|808C4F| BRA .block_size_set

.not_expanded
|808C51| PHA
|808C52| LDA.b #$00
|808C54| XBA
|808C55| LDA.b $62
|808C57| AND.b #$1F

.block_size_set
|808C59| TAX
|808C5A| INX
|808C5B| PLA
|808C5C| CMP.b #$00
|808C5E| BPL .set_a_commands

|808C60| JMP.w .set_b_commands

.set_a_commands
|808C63| CMP.b #$20
|808C65| BEQ .repeating_byte

|808C67| CMP.b #$40
|808C69| BEQ .repeating_word

|808C6B| CMP.b #$60
|808C6D| BNE .raw_copy

|808C6F| JMP.w .arithmetic_sequence

.raw_copy
|808C72| PHX
|808C73| LDX.b $5F
|808C75| LDA.w $0000,X
|808C78| INX
|808C79| BNE .no_wrap_c

|808C7B| JSR WrapToNextBank

.no_wrap_c
|808C7E| STX.b $5F
|808C80| PLX
|808C81| PHA
|808C82| TYA
|808C83| LSR A
|808C84| PLA
|808C85| BCS .high_byte_data_a

|808C87| STA.l VMDATA
|808C8B| BRA .vm_written_a

.high_byte_data_a
|808C8D| STA.l VMDATAH

.vm_written_a
|808C91| INY
|808C92| DEX
|808C93| BNE .raw_copy

|808C95| JMP.w .next_command

;---------------------------------------------------------------------------------------------------

.repeating_byte
|808C98| PHX
|808C99| LDX.b $5F
|808C9B| LDA.w $0000,X
|808C9E| INX
|808C9F| BNE .no_wrap_d

|808CA1| JSR WrapToNextBank

.no_wrap_d
|808CA4| STX.b $5F
|808CA6| PLX

.next_repeating_byte
|808CA7| PHA
|808CA8| TYA
|808CA9| LSR A
|808CAA| PLA
|808CAB| BCS .high_byte_data_b

|808CAD| STA.l VMDATA
|808CB1| BRA .vm_written_b

.high_byte_data_b
|808CB3| STA.l VMDATAH

.vm_written_b
|808CB7| INY
|808CB8| DEX
|808CB9| BNE .next_repeating_byte

|808CBB| JMP.w .next_command

;---------------------------------------------------------------------------------------------------

.repeating_word
|808CBE| PHX
|808CBF| LDX.b $5F
|808CC1| LDA.w $0000,X
|808CC4| INX
|808CC5| BNE .no_wrap_e

|808CC7| JSR WrapToNextBank

.no_wrap_e
|808CCA| STX.b $5F
|808CCC| PLX
|808CCD| STA.b $62
|808CCF| PHX
|808CD0| LDX.b $5F
|808CD2| LDA.w $0000,X
|808CD5| INX
|808CD6| BNE .no_wrap_f

|808CD8| JSR WrapToNextBank

.no_wrap_f
|808CDB| STX.b $5F
|808CDD| PLX
|808CDE| STA.b $63

;---------------------------------------------------------------------------------------------------

.next_repeating_word
|808CE0| LDA.b $62
|808CE2| PHA
|808CE3| TYA
|808CE4| LSR A
|808CE5| PLA
|808CE6| BCS .high_byte_data_c

|808CE8| STA.l VMDATA
|808CEC| BRA .vm_written_c

.high_byte_data_c
|808CEE| STA.l VMDATAH

.vm_written_c
|808CF2| INY
|808CF3| DEX
|808CF4| BEQ .done_repeating_word

|808CF6| LDA.b $63
|808CF8| PHA
|808CF9| TYA
|808CFA| LSR A
|808CFB| PLA
|808CFC| BCS .high_byte_data_d

|808CFE| STA.l VMDATA
|808D02| BRA .vm_written_d

.high_byte_data_d
|808D04| STA.l VMDATAH

.vm_written_d
|808D08| INY
|808D09| DEX
|808D0A| BNE .next_repeating_word

.done_repeating_word
|808D0C| JMP.w .next_command

;---------------------------------------------------------------------------------------------------

.arithmetic_sequence
|808D0F| PHX
|808D10| LDX.b $5F
|808D12| LDA.w $0000,X
|808D15| INX
|808D16| BNE .no_wrap_g

|808D18| JSR WrapToNextBank

.no_wrap_g
|808D1B| STX.b $5F
|808D1D| PLX

.next_arithmetic
|808D1E| PHA
|808D1F| TYA
|808D20| LSR A
|808D21| PLA
|808D22| BCS .high_byte_data_e

|808D24| STA.l VMDATA
|808D28| BRA .vm_written_e

.high_byte_data_e
|808D2A| STA.l VMDATAH

.vm_written_e
|808D2E| INY
|808D2F| INC A
|808D30| DEX
|808D31| BNE .next_arithmetic

|808D33| JMP.w .next_command

;---------------------------------------------------------------------------------------------------

.set_b_commands
|808D36| CMP.b #$C0
|808D38| BCS .relative_past_copy

.absolute_past_copy
|808D3A| AND.b #$20
|808D3C| STA.b $68
|808D3E| PHX
|808D3F| LDX.b $5F
|808D41| LDA.w $0000,X
|808D44| INX
|808D45| BNE .no_wrap_h

|808D47| JSR WrapToNextBank

.no_wrap_h
|808D4A| STX.b $5F
|808D4C| PLX
|808D4D| STA.b $62
|808D4F| PHX
|808D50| LDX.b $5F
|808D52| LDA.w $0000,X
|808D55| INX
|808D56| BNE .no_wrap_i

|808D58| JSR WrapToNextBank

.no_wrap_i
|808D5B| STX.b $5F
|808D5D| PLX
|808D5E| STA.b $63
|808D60| REP #$20
|808D62| LDA.b $64
|808D64| CLC
|808D65| ADC.b $62
|808D67| STA.b $62

;---------------------------------------------------------------------------------------------------

.next_past_copy
|808D69| PHX
|808D6A| REP #$20
|808D6C| LDA.b $62
|808D6E| LSR A
|808D6F| STA.l VMADDR
|808D73| LDA.l VMDATALREAD
|808D77| LDA.l VMDATALREAD
|808D7B| BCC .use_low_byte

|808D7D| XBA

.use_low_byte
|808D7E| INC.b $62
|808D80| SEP #$20
|808D82| LDX.b $68
|808D84| BEQ .no_byte_flip

|808D86| EOR.b #$FF

.no_byte_flip
|808D88| PHA
|808D89| REP #$20
|808D8B| TYA
|808D8C| LSR A
|808D8D| STA.l VMADDR
|808D91| SEP #$20
|808D93| PLA
|808D94| PHA
|808D95| TYA
|808D96| LSR A
|808D97| PLA
|808D98| BCS .high_byte_data_f

|808D9A| STA.l VMDATA
|808D9E| BRA .vm_written_f

.high_byte_data_f
|808DA0| STA.l VMDATAH

.vm_written_f
|808DA4| INY
|808DA5| PLX
|808DA6| DEX
|808DA7| BNE .next_past_copy

|808DA9| JMP.w .next_command

;---------------------------------------------------------------------------------------------------

.relative_past_copy
|808DAC| AND.b #$20
|808DAE| STA.b $68
|808DB0| PHX
|808DB1| LDX.b $5F
|808DB3| LDA.w $0000,X
|808DB6| INX
|808DB7| BNE .no_wrap_j

|808DB9| JSR WrapToNextBank

.no_wrap_j
|808DBC| STX.b $5F
|808DBE| PLX
|808DBF| STA.b $62
|808DC1| STZ.b $63
|808DC3| REP #$20
|808DC5| TYA
|808DC6| SEC
|808DC7| SBC.b $62
|808DC9| STA.b $62
|808DCB| BRA .next_past_copy

;===================================================================================================

ROUTINE_808DCD:
|808DCD| JSL Clear0800at7F2000
|808DD1| JSL Clear0800at7F3000
|808DD5| JSL Clear0800at7F4000

|808DD9| SEP #$30

|808DDB| JSL ROUTINE_8087D5
|808DDF| JSL ROUTINE_808855
|808DE3| JSL ROUTINE_8088D5

|808DE7| RTS

;===================================================================================================

Clear0800at7F2000:
|808DE8| REP #$30

|808DEA| PHB

|808DEB| LDA.w #$0000
|808DEE| STA.l $7F2000

|808DF2| LDX.w #$2000
|808DF5| LDY.w #$2001
|808DF8| LDA.w #$07FE

|808DFB| MVN $7F,$7F

|808DFE| PLB
|808DFF| RTL

;===================================================================================================

Clear0800at7F3000:
|808E00| REP #$30

|808E02| PHB

|808E03| LDA.w #$0000
|808E06| STA.l $7F3000

|808E0A| LDX.w #$3000
|808E0D| LDY.w #$3001
|808E10| LDA.w #$07FE
|808E13| MVN $7F,$7F

|808E16| PLB
|808E17| RTL

;===================================================================================================

Clear0800at7F4000:
|808E18| REP #$30

|808E1A| PHB

|808E1B| LDA.w #$0000
|808E1E| STA.l $7F4000

|808E22| LDX.w #$4000
|808E25| LDY.w #$4001
|808E28| LDA.w #$07FE
|808E2B| MVN $7F,$7F

|808E2E| PLB
|808E2F| RTL

;===================================================================================================

Reset:
|808E30| SEI

|808E31| CLC
|808E32| XCE

|808E33| SEP #$20

|808E35| LDA.b #$00
|808E37| STA.l $007FF7

|808E3B| REP #$30

|808E3D| LDX.w #$1FFF
|808E40| TXS

|808E41| LDY.w #$0000
|808E44| PHY
|808E45| PLD

|808E46| PHK
|808E47| PLB

|808E48| BRA .skip_literally_the_same_code

|808E4A| SEI

|808E4B| CLC
|808E4C| XCE

|808E4D| SEP #$20

|808E4F| LDA.b #$00
|808E51| STA.l $007FF7

|808E55| REP #$30

|808E57| LDX.w #$1FFF
|808E5A| TXS

|808E5B| LDY.w #$0000
|808E5E| PHY
|808E5F| PLD

; PHK AFTER THE JML TO USE FASTROM PROPERLY NEXT TIME
|808E60| PHK
|808E61| PLB

.skip_literally_the_same_code
|808E62| JML .fast

;---------------------------------------------------------------------------------------------------

.fast
|808E66| PHB

|808E67| SEP #$20

; check for programmer initials
|808E69| LDA.l $700000
|808E6D| CMP.b #$79 ; 'y' for Yukami
|808E6F| BNE .bad_sram

|808E71| LDA.l $700001
|808E75| CMP.b #$73 ; 's' for Suzuki
|808E77| BNE .bad_sram

|808E79| LDA.l $700002
|808E7D| CMP.b #$6B ; 'k' for Katayama
|808E7F| BEQ .sram_is_fine

.bad_sram
|808E81| LDA.b #$79
|808E83| STA.l $700000

|808E87| LDA.b #$73
|808E89| STA.l $700001

|808E8D| LDA.b #$6B
|808E8F| STA.l $700002

|808E93| REP #$30

|808E95| LDA.w #$0000
|808E98| STA.l $700003

|808E9C| LDX.w #$0003
|808E9F| LDY.w #$0004
|808EA2| LDA.w #$07FB
|808EA5| MVN $70, $70

|808EA8| JSL ROUTINE_81BF06
|808EAC| JSL ROUTINE_81AC7E

;---------------------------------------------------------------------------------------------------

.sram_is_fine
|808EB0| REP #$30

; clear WRAM
|808EB2| LDA.w #$0000
|808EB5| STA.b $00

|808EB7| LDX.w #$0000
|808EBA| LDY.w #$0001
|808EBD| LDA.w #$1FFE

|808EC0| MVN $00, $00

|808EC3| LDA.w #$0000
|808EC6| STA.l $7E2000

|808ECA| LDX.w #$0000
|808ECD| LDY.w #$0001
|808ED0| LDA.w #$DFFE

|808ED3| MVN $7E,$7E

|808ED6| LDA.w #$0000
|808ED9| STA.l $7F0000

|808EDD| LDX.w #$0000
|808EE0| LDY.w #$0001
|808EE3| LDA.w #$FFFE
|808EE6| MVN $7F, $7F

|808EE9| PLB

;---------------------------------------------------------------------------------------------------

|808EEA| SEP #$20

|808EEC| LDA.b #$01
|808EEE| STA.b $9D
|808EF0| STA.w MEMSEL
|808EF3| JSL ROUTINE_8B8003

|808EF7| REP #$20
|808EF9| LDA.l $7000B6
|808EFD| BNE CODE_808F05

|808EFF| JSL ROUTINE_8B8009
|808F03| BRA CODE_808F09

CODE_808F05:
|808F05| JSL ROUTINE_8B8006

CODE_808F09:
|808F09| SEP #$30

|808F0B| STZ.w NMITIMEN
|808F0E| STZ.b $97

|808F10| LDA.b #$80
|808F12| STA.w INIDISP
|808F15| STA.b $6A

|808F17| JSR ROUTINE_808000
|808F1A| JSR ROUTINE_808036
|808F1D| JSR ROUTINE_808DCD
|808F20| JSL ClearOAMProbably_808506
|808F24| JSL EnableNMI_808334

; TODO is this setting up MVN / MVP?
|808F28| SEP #$20

|808F2A| LDA.b #$54
|808F2C| STA.b $54
|808F2E| STZ.b $55
|808F30| STZ.b $56

|808F32| LDA.b #$6B
|808F34| STA.b $57

|808F36| LDA.b #$44
|808F38| STA.b $58
|808F3A| STZ.b $59
|808F3C| STZ.b $5A

|808F3E| LDA.b #$6B
|808F40| STA.b $5B

|808F42| LDA.b #$01
|808F44| STA.b $A0

|808F46| REP #$30

|808F48| JML ROUTINE_80CCE7

;===================================================================================================

Interrupt_COP:
|808F4C| RTI

;===================================================================================================

Interrupt_BRK:
|808F4D| RTI

;===================================================================================================

UNREACH_808F4E:
|808F5E| db $23,$83

;---------------------------------------------------------------------------------------------------

Interrupt_IRQ:
|808F50| PHP
|808F51| PHB
|808F52| PHK
|808F53| PLB
|808F54| REP #$30
|808F56| SEI
|808F57| PHD
|808F58| PHA
|808F59| PHX
|808F5A| PHY
|808F5B| JML .fast

;---------------------------------------------------------------------------------------------------

.fast
|808F5F| SEP #$30
|808F61| LDA.w TIMEUP
|808F64| AND.b #$80
|808F66| BEQ .exit

|808F68| LDA.b $97
|808F6A| AND.b #$CF
|808F6C| STA.w NMITIMEN
|808F6F| STA.b $97
|808F71| LDA.b $E3
|808F73| CLC
|808F74| ADC.b #$88
|808F76| STA.w BG1HOFS
|808F79| LDA.b $E4
|808F7B| STA.w BG1HOFS

.exit
|808F7E| REP #$30
|808F80| PLY
|808F81| PLX
|808F82| PLA
|808F83| PLD
|808F84| CLI
|808F85| PLB
|808F86| PLP
|808F87| RTI

;===================================================================================================

Interrupt_NMI:
|808F88| PHP
|808F89| PHB
|808F8A| PHK
|808F8B| PLB
|808F8C| REP #$30
|808F8E| PHD
|808F8F| PHA
|808F90| PHX
|808F91| PHY
|808F92| JML .fast

;---------------------------------------------------------------------------------------------------

.fast
|808F96| LDA.w #$0000
|808F99| PHA
|808F9A| PLD
|808F9B| SEP #$30
|808F9D| LDA.w RDNMI
|808FA0| LDA.b $DD
|808FA2| BEQ CODE_808FCA

|808FA4| JSL NMI_TransferOAM
|808FA8| JSL ROUTINE_8083F9
|808FAC| JSL ROUTINE_808471
|808FB0| JSL NMI_UpdateRegisters
|808FB4| JSR NMI_SomeDMA_80900D
|808FB7| JSR ROUTINE_808FE7
|808FBA| JSL ROUTINE_8B8000
|808FBE| JSL ReadController
|808FC2| STZ.b $DD
|808FC4| INC.b $DE
|808FC6| STZ.b $E1
|808FC8| BRA CODE_808FD8

CODE_808FCA:
|808FCA| JSL ROUTINE_8B8000
|808FCE| INC.b $E1
|808FD0| LDA.b $E1
|808FD2| CMP.b $E2
|808FD4| BCC CODE_808FD8

|808FD6| STA.b $E2

CODE_808FD8:
|808FD8| JSL IncrementalRandom
|808FDC| REP #$30
|808FDE| INC.b $DF
|808FE0| PLY
|808FE1| PLX
|808FE2| PLA
|808FE3| PLD
|808FE4| PLB
|808FE5| PLP
|808FE6| RTI

;===================================================================================================

ROUTINE_808FE7:
|808FE7| LDA.b $9E
|808FE9| STA.w MDMAEN

|808FEC| STZ.b $9E

|808FEE| LDA.b $9C
|808FF0| ORA.b $9F
|808FF2| STA.b $9C
|808FF4| STA.w HDMAEN

|808FF7| RTS

;===================================================================================================

WaitForNMI_n_Times:
|808FF8| PHP

|808FF9| PHB
|808FFA| PHK
|808FFB| PLB

|808FFC| SEP #$20

|808FFE| STA.w $066E

.next
|809001| JSL WaitForNMI

|809005| DEC.w $066E
|809008| BNE .next

|80900A| PLB
|80900B| PLP

|80900C| RTL

;===================================================================================================
; TODO
;===================================================================================================
NMI_SomeDMA_80900D:
|80900D| SEP #$30

|80900F| LDA.w $12E6
|809012| BEQ .exit

|809014| STZ.w $12E6

|809017| LDA.b #$00
|809019| STA.w DMA3ADDR
|80901C| LDA.b #$20
|80901E| STA.w DMA3ADDRH
|809021| LDA.b #$7F
|809023| STA.w DMA3ADDRB

|809026| LDA.b #$00
|809028| STA.w DMA3SIZE
|80902B| LDA.b #$07
|80902D| STA.w DMA3SIZEH
|809030| LDA.b #$01
|809032| STA.w DMA3MODE

|809035| LDA.b #VMDATA
|809037| STA.w DMA3PORT

|80903A| LDA.b #$80
|80903C| STA.w VMAIN

|80903F| LDA.b #$00
|809041| STA.w VMADDR

|809044| LDA.b #$18
|809046| STA.w VMADDRH

|809049| LDA.b #$08
|80904B| STA.w MDMAEN

.exit
|80904E| RTS

;===================================================================================================

ROUTINE_80904F:
|80904F| PHP

|809050| PHB
|809051| PHK
|809052| PLB

|809053| SEP #$30

|809055| JSR ROUTINE_80906F
|809058| BCC .exit

|80905A| LDA.b #$00
|80905C| STA.l $7E27EE
|809060| STA.l $7E27F3
|809064| STA.l $7E27ED
|809068| STA.l $7E27DB

.exit
|80906C| PLB
|80906D| PLP

|80906E| RTL

;===================================================================================================

ROUTINE_80906F:
|80906F| LDA.b #$FF
|809071| STA.w $1BB3
|809074| JSR ROUTINE_80976F
|809077| BCC CODE_80907C

|809079| JMP.w CODE_8090DE

CODE_80907C:
|80907C| LDA.w $1471
|80907F| STA.w $1411
|809082| LDA.w $1475
|809085| STA.w $1415
|809088| JSR ROUTINE_80CCBD
|80908B| JSR ROUTINE_80A352
|80908E| JSR ROUTINE_809B64
|809091| BCC CODE_809095

|809093| BRA CODE_8090DE

CODE_809095:
|809095| LDA.w $1B92
|809098| BEQ CODE_8090A4

CODE_80909A:
|80909A| LDA.w $146D
|80909D| BNE CODE_8090DC

|80909F| JSR ROUTINE_80A2ED
|8090A2| BRA CODE_8090DE

CODE_8090A4:
|8090A4| LDA.w $146D
|8090A7| BNE CODE_8090BB

|8090A9| JSR ROUTINE_809114
|8090AC| BCS CODE_80909A

|8090AE| JSR ROUTINE_809833
|8090B1| BCS CODE_8090DE

|8090B3| JSR ROUTINE_809BE7
|8090B6| LDA.w $1B92
|8090B9| BNE CODE_8090DE

CODE_8090BB:
|8090BB| JSR ROUTINE_809561
|8090BE| BCS CODE_8090DE

|8090C0| JSR ROUTINE_80A37C
|8090C3| LDA.l $7E27DB
|8090C7| CMP.b #$0B
|8090C9| BEQ CODE_8090CF

|8090CB| CMP.b #$0C
|8090CD| BNE CODE_8090D5

CODE_8090CF:
|8090CF| LDA.b #$00
|8090D1| STA.l $7E27DB

CODE_8090D5:
|8090D5| LDA.b #$7E
|8090D7| PHA
|8090D8| PLB
|8090D9| JSR ROUTINE_80A48B

CODE_8090DC:
|8090DC| CLC
|8090DD| RTS

CODE_8090DE:
|8090DE| SEC
|8090DF| RTS

;===================================================================================================

ROUTINE_8090E0:
|8090E0| PHP
|8090E1| PHB
|8090E2| PHK
|8090E3| PLB
|8090E4| LDA.b #$0B
|8090E6| STA.l $7E27DB
|8090EA| LDA.b #$C0
|8090EC| STA.w $1BAB
|8090EF| LDA.b #$00
|8090F1| STA.w $1BB1
|8090F4| JSR ROUTINE_80C9A6
|8090F7| LDA.b #$00
|8090F9| STA.b $E2
|8090FB| STA.l $7E27EE
|8090FF| STA.l $7E27F3
|809103| STA.l $7E27ED
|809107| LDA.b #$7E
|809109| PHA
|80910A| PLB
|80910B| JSR ROUTINE_80BD5D
|80910E| JSR ROUTINE_80C3BF
|809111| PLB
|809112| PLP
|809113| RTL

;===================================================================================================

ROUTINE_809114:
|809114| LDX.b #$01
|809116| LDA.w $147D
|809119| BEQ CODE_80911C

|80911B| INX

CODE_80911C:
|80911C| STX.w $1BAF
|80911F| LDY.w $1416
|809122| STY.w $1BAE
|809125| LDA.w $0830,Y
|809128| BNE CODE_80912D

|80912A| JMP.w CODE_8091FB

CODE_80912D:
|80912D| LDA.w $081F,Y
|809130| BEQ CODE_809192

|809132| CMP.b #$FF
|809134| BEQ CODE_809192

|809136| LDA.w $090F,Y
|809139| BNE CODE_809192

|80913B| LDA.w $081E,Y
|80913E| BNE CODE_809192

|809140| DEC.w $1BAE
|809143| LDY.w $1BAE
|809146| LDA.b #$00
|809148| STA.w $1B90
|80914B| LDA.w $0820,Y
|80914E| JSR SomeParamCheck_809742
|809151| AND.b #$07
|809153| STA.w $1B8F
|809156| LDA.w $1B90
|809159| STA.w $1BA5

CODE_80915C:
|80915C| DEC.w $1BAE
|80915F| LDY.w $1BAE
|809162| LDA.w $0830,Y
|809165| BNE CODE_80917F

CODE_809167:
|809167| LDA.w $1BAE
|80916A| CLC
|80916B| ADC.b #$10
|80916D| STA.w $1BAE
|809170| LDY.w $1BAE
|809173| LDA.w $0830,Y
|809176| BEQ CODE_809167

|809178| JSR ROUTINE_809242
|80917B| BCC CODE_809192

|80917D| BRA CODE_8091FD

CODE_80917F:
|80917F| LDA.w $0820,Y
|809182| CMP.b #$FF
|809184| BEQ CODE_809192

|809186| JSR ROUTINE_8093DF
|809189| BCS CODE_8091FD

|80918B| LDA.w $081F,Y
|80918E| BEQ CODE_80915C

|809190| BNE CODE_809192

CODE_809192:
|809192| LDY.w $1416
|809195| STY.w $1BAE
|809198| LDA.w $0821,Y
|80919B| BEQ CODE_8091FB

|80919D| CMP.b #$FF
|80919F| BEQ CODE_8091FB

|8091A1| LDA.w $0911,Y
|8091A4| BNE CODE_8091FB

|8091A6| LDA.w $0822,Y
|8091A9| BNE CODE_8091FB

|8091AB| INC.w $1BAE
|8091AE| LDY.w $1BAE
|8091B1| LDA.b #$00
|8091B3| STA.w $1B90
|8091B6| LDA.w $0820,Y
|8091B9| JSR SomeParamCheck_809742
|8091BC| AND.b #$07
|8091BE| STA.w $1B8F
|8091C1| LDA.w $1B90
|8091C4| STA.w $1BA5

CODE_8091C7:
|8091C7| INC.w $1BAE
|8091CA| LDY.w $1BAE
|8091CD| LDA.w $0830,Y
|8091D0| BNE CODE_8091EA

CODE_8091D2:
|8091D2| LDA.w $1BAE
|8091D5| CLC
|8091D6| ADC.b #$10
|8091D8| STA.w $1BAE
|8091DB| LDY.w $1BAE
|8091DE| LDA.w $0830,Y
|8091E1| BEQ CODE_8091D2

|8091E3| JSR ROUTINE_809310
|8091E6| BCS CODE_80922E

|8091E8| BCC CODE_8091FB

CODE_8091EA:
|8091EA| LDA.w $0820,Y
|8091ED| CMP.b #$FF
|8091EF| BEQ CODE_8091FB

|8091F1| JSR ROUTINE_80948F
|8091F4| BCS CODE_80922E

|8091F6| LDA.w $0821,Y
|8091F9| BEQ CODE_8091C7

CODE_8091FB:
|8091FB| CLC
|8091FC| RTS

CODE_8091FD:
|8091FD| LDA.w $1BAF
|809200| CMP.b #$01
|809202| BNE CODE_809222

|809204| LDA.b #$02

CODE_809206:
|809206| STA.w $1B94
|809209| LDA.b #$20
|80920B| STA.w $1B95
|80920E| LDA.b #$FF
|809210| STA.w $1B96

CODE_809213:
|809213| LDA.b #$01
|809215| STA.w $1B92
|809218| LDA.b #$00
|80921A| STA.w $1B93
|80921D| STA.w $1BAB
|809220| SEC
|809221| RTS

CODE_809222:
|809222| LDA.b #$20
|809224| STA.w $1B94
|809227| LDA.b #$FF
|809229| STA.w $1B95
|80922C| BRA CODE_809213

CODE_80922E:
|80922E| LDA.w $1BAF
|809231| CMP.b #$02
|809233| BNE CODE_809222

|809235| LDA.b #$01
|809237| BNE CODE_809206

CODE_809239:
|809239| LDA.w $1B90
|80923C| BNE CODE_809240

|80923E| CLC
|80923F| RTS

CODE_809240:
|809240| SEC
|809241| RTS

;===================================================================================================

ROUTINE_809242:
|809242| LDA.w $1BA5
|809245| STA.w $1B90
|809248| LDX.w $090F,Y
|80924B| LDA.w $081F,Y
|80924E| JSR SomeParamCheck_809541
|809251| BCC CODE_809260

|809253| LDX.w $0911,Y
|809256| LDA.w $0821,Y
|809259| JSR SomeParamCheck_809541
|80925C| BCC CODE_809260

CODE_80925E:
|80925E| BRA CODE_809239

CODE_809260:
|809260| LDA.w $1BA5
|809263| STA.w $1B90
|809266| LDX.w $08EE,Y
|809269| LDA.w $07FE,Y
|80926C| JSR SomeParamCheck_809541
|80926F| BCC CODE_80927C

|809271| LDX.w $08FF,Y
|809274| LDA.w $080F,Y
|809277| JSR SomeParamCheck_809541
|80927A| BCS CODE_80925E

CODE_80927C:
|80927C| LDA.w $1BA5
|80927F| STA.w $1B90
|809282| LDX.w $0921,Y
|809285| LDA.w $0831,Y
|809288| JSR SomeParamCheck_809541
|80928B| BCC CODE_809298

|80928D| LDX.w $0932,Y
|809290| LDA.w $0842,Y
|809293| JSR SomeParamCheck_809541
|809296| BCS CODE_80925E

CODE_809298:
|809298| LDA.w $1BA5
|80929B| STA.w $1B90
|80929E| LDX.w $091F,Y
|8092A1| LDA.w $082F,Y
|8092A4| JSR SomeParamCheck_809541
|8092A7| BCC CODE_8092B4

|8092A9| LDX.w $092E,Y
|8092AC| LDA.w $083E,Y
|8092AF| JSR SomeParamCheck_809541
|8092B2| BCS CODE_80925E

CODE_8092B4:
|8092B4| LDA.w $1BA5
|8092B7| STA.w $1B90
|8092BA| LDX.w $090F,Y
|8092BD| LDA.w $081F,Y
|8092C0| JSR SomeParamCheck_809541
|8092C3| BCC CODE_8092D0

|8092C5| LDX.w $090E,Y
|8092C8| LDA.w $081E,Y
|8092CB| JSR SomeParamCheck_809541
|8092CE| BCS CODE_80925E

CODE_8092D0:
|8092D0| LDA.w $1BA5
|8092D3| STA.w $1B90
|8092D6| LDX.w $0911,Y
|8092D9| LDA.w $0821,Y
|8092DC| JSR SomeParamCheck_809541
|8092DF| BCC CODE_8092EF

|8092E1| LDX.w $0912,Y
|8092E4| LDA.w $0822,Y
|8092E7| JSR SomeParamCheck_809541
|8092EA| BCC CODE_8092EF

|8092EC| JMP.w CODE_80925E

CODE_8092EF:
|8092EF| LDA.w $1BA5
|8092F2| STA.w $1B90
|8092F5| LDX.w $0920,Y
|8092F8| LDA.w $0830,Y
|8092FB| JSR SomeParamCheck_809541
|8092FE| BCC CODE_80930E

|809300| LDX.w $0930,Y
|809303| LDA.w $0840,Y
|809306| JSR SomeParamCheck_809541
|809309| BCC CODE_80930E

|80930B| JMP.w CODE_80925E

CODE_80930E:
|80930E| CLC
|80930F| RTS

;===================================================================================================

ROUTINE_809310:
|809310| LDA.w $1BA5
|809313| STA.w $1B90
|809316| LDX.w $090F,Y
|809319| LDA.w $081F,Y
|80931C| JSR SomeParamCheck_809541
|80931F| BCC CODE_80932F

|809321| LDX.w $0911,Y
|809324| LDA.w $0821,Y
|809327| JSR SomeParamCheck_809541
|80932A| BCC CODE_80932F

CODE_80932C:
|80932C| JMP.w CODE_809239

CODE_80932F:
|80932F| LDA.w $1BA5
|809332| STA.w $1B90
|809335| LDX.w $08F2,Y
|809338| LDA.w $0802,Y
|80933B| JSR SomeParamCheck_809541
|80933E| BCC CODE_80934B

|809340| LDX.w $0901,Y
|809343| LDA.w $0811,Y
|809346| JSR SomeParamCheck_809541
|809349| BCS CODE_80932C

CODE_80934B:
|80934B| LDA.w $1BA5
|80934E| STA.w $1B90
|809351| LDX.w $0921,Y
|809354| LDA.w $0831,Y
|809357| JSR SomeParamCheck_809541
|80935A| BCC CODE_809367

|80935C| LDX.w $0932,Y
|80935F| LDA.w $0842,Y
|809362| JSR SomeParamCheck_809541
|809365| BCS CODE_80932C

CODE_809367:
|809367| LDA.w $1BA5
|80936A| STA.w $1B90
|80936D| LDX.w $091F,Y
|809370| LDA.w $082F,Y
|809373| JSR SomeParamCheck_809541
|809376| BCC CODE_809383

|809378| LDX.w $092E,Y
|80937B| LDA.w $083E,Y
|80937E| JSR SomeParamCheck_809541
|809381| BCS CODE_80932C

CODE_809383:
|809383| LDA.w $1BA5
|809386| STA.w $1B90
|809389| LDX.w $090F,Y
|80938C| LDA.w $081F,Y
|80938F| JSR SomeParamCheck_809541
|809392| BCC CODE_80939F

|809394| LDX.w $090E,Y
|809397| LDA.w $081E,Y
|80939A| JSR SomeParamCheck_809541
|80939D| BCS CODE_80932C

CODE_80939F:
|80939F| LDA.w $1BA5
|8093A2| STA.w $1B90
|8093A5| LDX.w $0911,Y
|8093A8| LDA.w $0821,Y
|8093AB| JSR SomeParamCheck_809541
|8093AE| BCC CODE_8093BE

|8093B0| LDX.w $0912,Y
|8093B3| LDA.w $0822,Y
|8093B6| JSR SomeParamCheck_809541
|8093B9| BCC CODE_8093BE

|8093BB| JMP.w CODE_80932C

CODE_8093BE:
|8093BE| LDA.w $1BA5
|8093C1| STA.w $1B90
|8093C4| LDX.w $0920,Y
|8093C7| LDA.w $0830,Y
|8093CA| JSR SomeParamCheck_809541
|8093CD| BCC CODE_8093DD

|8093CF| LDX.w $0930,Y
|8093D2| LDA.w $0840,Y
|8093D5| JSR SomeParamCheck_809541
|8093D8| BCC CODE_8093DD

|8093DA| JMP.w CODE_80932C

CODE_8093DD:
|8093DD| CLC
|8093DE| RTS

;===================================================================================================

ROUTINE_8093DF:
|8093DF| LDA.w $1BA5
|8093E2| STA.w $1B90
|8093E5| LDX.w $08EE,Y
|8093E8| LDA.w $07FE,Y
|8093EB| JSR SomeParamCheck_809541
|8093EE| BCC CODE_8093FE

|8093F0| LDX.w $08FF,Y
|8093F3| LDA.w $080F,Y
|8093F6| JSR SomeParamCheck_809541
|8093F9| BCC CODE_8093FE

CODE_8093FB:
|8093FB| JMP.w CODE_809239

CODE_8093FE:
|8093FE| LDA.w $1BA5
|809401| STA.w $1B90
|809404| LDX.w $08F2,Y
|809407| LDA.w $0802,Y
|80940A| JSR SomeParamCheck_809541
|80940D| BCC CODE_80941A

|80940F| LDX.w $0901,Y
|809412| LDA.w $0811,Y
|809415| JSR SomeParamCheck_809541
|809418| BCS CODE_8093FB

CODE_80941A:
|80941A| LDA.w $1BA5
|80941D| STA.w $1B90
|809420| LDX.w $0921,Y
|809423| LDA.w $0831,Y
|809426| JSR SomeParamCheck_809541
|809429| BCC CODE_809436

|80942B| LDX.w $0932,Y
|80942E| LDA.w $0842,Y
|809431| JSR SomeParamCheck_809541
|809434| BCS CODE_8093FB

CODE_809436:
|809436| LDA.w $1BA5
|809439| STA.w $1B90
|80943C| LDX.w $091F,Y
|80943F| LDA.w $082F,Y
|809442| JSR SomeParamCheck_809541
|809445| BCC CODE_809452

|809447| LDX.w $092E,Y
|80944A| LDA.w $083E,Y
|80944D| JSR SomeParamCheck_809541
|809450| BCS CODE_8093FB

CODE_809452:
|809452| LDA.w $1BA5
|809455| STA.w $1B90
|809458| LDX.w $090F,Y
|80945B| LDA.w $081F,Y
|80945E| JSR SomeParamCheck_809541
|809461| BCC CODE_80946E

|809463| LDX.w $090E,Y
|809466| LDA.w $081E,Y
|809469| JSR SomeParamCheck_809541
|80946C| BCS CODE_8093FB

CODE_80946E:
|80946E| LDA.w $1BA5
|809471| STA.w $1B90
|809474| LDX.w $0920,Y
|809477| LDA.w $0830,Y
|80947A| JSR SomeParamCheck_809541
|80947D| BCC CODE_80948D

|80947F| LDX.w $0930,Y
|809482| LDA.w $0840,Y
|809485| JSR SomeParamCheck_809541
|809488| BCC CODE_80948D

|80948A| JMP.w CODE_8093FB

CODE_80948D:
|80948D| CLC
|80948E| RTS

;===================================================================================================

ROUTINE_80948F:
|80948F| LDA.w $1BA5
|809492| STA.w $1B90
|809495| LDX.w $08EE,Y
|809498| LDA.w $07FE,Y
|80949B| JSR SomeParamCheck_809541
|80949E| BCC CODE_8094AE

|8094A0| LDX.w $08FF,Y
|8094A3| LDA.w $080F,Y
|8094A6| JSR SomeParamCheck_809541
|8094A9| BCC CODE_8094AE

CODE_8094AB:
|8094AB| JMP.w CODE_809239

CODE_8094AE:
|8094AE| LDA.w $1BA5
|8094B1| STA.w $1B90
|8094B4| LDX.w $08F2,Y
|8094B7| LDA.w $0802,Y
|8094BA| JSR SomeParamCheck_809541
|8094BD| BCC CODE_8094CA

|8094BF| LDX.w $0901,Y
|8094C2| LDA.w $0811,Y
|8094C5| JSR SomeParamCheck_809541
|8094C8| BCS CODE_8094AB

CODE_8094CA:
|8094CA| LDA.w $1BA5
|8094CD| STA.w $1B90
|8094D0| LDX.w $0921,Y
|8094D3| LDA.w $0831,Y
|8094D6| JSR SomeParamCheck_809541
|8094D9| BCC CODE_8094E6

|8094DB| LDX.w $0932,Y
|8094DE| LDA.w $0842,Y
|8094E1| JSR SomeParamCheck_809541
|8094E4| BCS CODE_8094AB

CODE_8094E6:
|8094E6| LDA.w $1BA5
|8094E9| STA.w $1B90
|8094EC| LDX.w $091F,Y
|8094EF| LDA.w $082F,Y
|8094F2| JSR SomeParamCheck_809541
|8094F5| BCC CODE_809502

|8094F7| LDX.w $092E,Y
|8094FA| LDA.w $083E,Y
|8094FD| JSR SomeParamCheck_809541
|809500| BCS CODE_8094AB

CODE_809502:
|809502| LDA.w $1BA5
|809505| STA.w $1B90
|809508| LDX.w $0911,Y
|80950B| LDA.w $0821,Y
|80950E| JSR SomeParamCheck_809541
|809511| BCC CODE_809520

|809513| LDX.w $0912,Y
|809516| LDA.w $0822,Y
|809519| JSR SomeParamCheck_809541
|80951C| BCC CODE_809520

|80951E| BRA CODE_8094AB

CODE_809520:
|809520| LDA.w $1BA5
|809523| STA.w $1B90
|809526| LDX.w $0920,Y
|809529| LDA.w $0830,Y
|80952C| JSR SomeParamCheck_809541
|80952F| BCC CODE_80953F

|809531| LDX.w $0930,Y
|809534| LDA.w $0840,Y
|809537| JSR SomeParamCheck_809541
|80953A| BCC CODE_80953F

|80953C| JMP.w CODE_8094AB

CODE_80953F:
|80953F| CLC
|809540| RTS

;===================================================================================================

SomeParamCheck_809541:
|809541| PHA
|809542| CMP.b #$00
|809544| BEQ .fail

|809546| CMP.b #$FF
|809548| BEQ .fail

|80954A| CMP.b #$07
|80954C| BEQ .fail

|80954E| AND.b #$07
|809550| CMP.w $1B8F
|809553| BNE .fail

|809555| TXA
|809556| BNE .fail

|809558| PLA
|809559| JSR SomeParamCheck_809742
|80955C| SEC
|80955D| RTS

.fail
|80955E| PLA
|80955F| CLC
|809560| RTS

;===================================================================================================

ROUTINE_809561:
|809561| LDA.l $7E27E9
|809565| CMP.b #$01
|809567| BNE CODE_80956B

|809569| CLC
|80956A| RTS

CODE_80956B:
|80956B| LDA.w $146D
|80956E| BEQ CODE_809572

|809570| CLC
|809571| RTS

CODE_809572:
|809572| LDY.b #$0F

CODE_809574:
|809574| PHY
|809575| LDA.w $0AE2,Y
|809578| CMP.b #$81
|80957A| BEQ CODE_809582

CODE_80957C:
|80957C| PLY
|80957D| DEY
|80957E| BPL CODE_809574

|809580| CLC
|809581| RTS

CODE_809582:
|809582| LDA.w $0AF2,Y
|809585| TAX
|809586| LDA.l UNREACH_80CCCD,X
|80958A| ORA.w $0B02,Y
|80958D| STA.w $1BB6
|809590| LDY.w $1BB6
|809593| LDA.w $0820,Y
|809596| STA.b $12

CODE_809598:
|809598| LDA.w $0830,Y
|80959B| BNE CODE_8095A4

|80959D| TYA
|80959E| CLC
|80959F| ADC.b #$10
|8095A1| TAY
|8095A2| BRA CODE_809598

CODE_8095A4:
|8095A4| STY.w $1BB6
|8095A7| LDA.b #$00
|8095A9| STA.w $1B90
|8095AC| LDY.w $1BB6
|8095AF| LDA.b $12
|8095B1| JSR SomeParamCheck_809742
|8095B4| AND.b #$07
|8095B6| STA.w $1B8F
|8095B9| LDA.w $0830,Y
|8095BC| CMP.b #$FF
|8095BE| BEQ CODE_8095D4

|8095C0| JSR SomeParamCheck_809752
|8095C3| BCC CODE_8095D4

|8095C5| LDA.w $0840,Y
|8095C8| JSR SomeParamCheck_809752
|8095CB| BCC CODE_8095D4

CODE_8095CD:
|8095CD| LDA.b #$04
|8095CF| STA.b $A8
|8095D1| PLX
|8095D2| SEC
|8095D3| RTS

CODE_8095D4:
|8095D4| LDA.b #$00
|8095D6| STA.w $1B90
|8095D9| LDY.w $1BB6
|8095DC| LDA.b $12
|8095DE| JSR SomeParamCheck_809742
|8095E1| AND.b #$07
|8095E3| STA.w $1B8F
|8095E6| LDA.w $081F,Y
|8095E9| CMP.b #$FF
|8095EB| BEQ CODE_8095FA

|8095ED| JSR SomeParamCheck_809752
|8095F0| BCC CODE_8095FA

|8095F2| LDA.w $0821,Y
|8095F5| JSR SomeParamCheck_809752
|8095F8| BCS CODE_8095CD

CODE_8095FA:
|8095FA| LDA.b #$00
|8095FC| STA.w $1B90
|8095FF| LDY.w $1BB6
|809602| LDA.b $12
|809604| JSR SomeParamCheck_809742
|809607| AND.b #$07
|809609| STA.w $1B8F
|80960C| LDA.w $081F,Y
|80960F| CMP.b #$FF
|809611| BEQ CODE_809620

|809613| JSR SomeParamCheck_809752
|809616| BCC CODE_809620

|809618| LDA.w $081E,Y
|80961B| JSR SomeParamCheck_809752
|80961E| BCS CODE_8095CD

CODE_809620:
|809620| LDA.b #$00
|809622| STA.w $1B90
|809625| LDY.w $1BB6
|809628| LDA.b $12
|80962A| JSR SomeParamCheck_809742
|80962D| AND.b #$07
|80962F| STA.w $1B8F
|809632| LDA.w $082F,Y
|809635| CMP.b #$FF
|809637| BEQ CODE_809646

|809639| JSR SomeParamCheck_809752
|80963C| BCC CODE_809646

|80963E| LDA.w $083E,Y
|809641| JSR SomeParamCheck_809752
|809644| BCS CODE_8095CD

CODE_809646:
|809646| LDA.b #$00
|809648| STA.w $1B90
|80964B| LDY.w $1BB6
|80964E| LDA.b $12
|809650| JSR SomeParamCheck_809742
|809653| AND.b #$07
|809655| STA.w $1B8F
|809658| LDA.w $0831,Y
|80965B| CMP.b #$FF
|80965D| BEQ CODE_80966F

|80965F| JSR SomeParamCheck_809752
|809662| BCC CODE_80966F

|809664| LDA.w $0842,Y
|809667| JSR SomeParamCheck_809752
|80966A| BCC CODE_80966F

|80966C| JMP.w CODE_8095CD

CODE_80966F:
|80966F| LDA.b #$00
|809671| STA.w $1B90
|809674| LDY.w $1BB6
|809677| LDA.b $12
|809679| JSR SomeParamCheck_809742
|80967C| AND.b #$07
|80967E| STA.w $1B8F
|809681| LDA.w $080F,Y
|809684| CMP.b #$FF
|809686| BEQ CODE_809698

|809688| JSR SomeParamCheck_809752
|80968B| BCC CODE_809698

|80968D| LDA.w $0831,Y
|809690| JSR SomeParamCheck_809752
|809693| BCC CODE_809698

|809695| JMP.w CODE_8095CD

CODE_809698:
|809698| LDA.b #$00
|80969A| STA.w $1B90
|80969D| LDY.w $1BB6
|8096A0| LDA.b $12
|8096A2| JSR SomeParamCheck_809742
|8096A5| AND.b #$07
|8096A7| STA.w $1B8F
|8096AA| LDA.w $0811,Y
|8096AD| CMP.b #$FF
|8096AF| BEQ CODE_8096C1

|8096B1| JSR SomeParamCheck_809752
|8096B4| BCC CODE_8096C1

|8096B6| LDA.w $082F,Y
|8096B9| JSR SomeParamCheck_809752
|8096BC| BCC CODE_8096C1

|8096BE| JMP.w CODE_8095CD

CODE_8096C1:
|8096C1| LDA.b #$00
|8096C3| STA.w $1B90
|8096C6| LDY.w $1BB6
|8096C9| LDA.b $12
|8096CB| JSR SomeParamCheck_809742
|8096CE| AND.b #$07
|8096D0| STA.w $1B8F
|8096D3| LDA.w $080F,Y
|8096D6| CMP.b #$FF
|8096D8| BEQ CODE_8096EA

|8096DA| JSR SomeParamCheck_809752
|8096DD| BCC CODE_8096EA

|8096DF| LDA.w $07FE,Y
|8096E2| JSR SomeParamCheck_809752
|8096E5| BCC CODE_8096EA

|8096E7| JMP.w CODE_8095CD

CODE_8096EA:
|8096EA| LDA.b #$00
|8096EC| STA.w $1B90
|8096EF| LDY.w $1BB6
|8096F2| LDA.b $12
|8096F4| JSR SomeParamCheck_809742
|8096F7| AND.b #$07
|8096F9| STA.w $1B8F
|8096FC| LDA.w $0811,Y
|8096FF| CMP.b #$FF
|809701| BEQ CODE_809713

|809703| JSR SomeParamCheck_809752
|809706| BCC CODE_809713

|809708| LDA.w $0802,Y
|80970B| JSR SomeParamCheck_809752
|80970E| BCC CODE_809713

|809710| JMP.w CODE_8095CD

CODE_809713:
|809713| LDA.b #$00
|809715| STA.w $1B90
|809718| LDY.w $1BB6
|80971B| LDA.b $12
|80971D| JSR SomeParamCheck_809742
|809720| AND.b #$07
|809722| STA.w $1B8F
|809725| LDA.w $0821,Y
|809728| CMP.b #$FF
|80972A| BNE CODE_80972F

CODE_80972C:
|80972C| JMP.w CODE_80957C

CODE_80972F:
|80972F| JSR SomeParamCheck_809752
|809732| BCC CODE_80972C

|809734| LDA.w $0822,Y
|809737| JSR SomeParamCheck_809752
|80973A| BCS CODE_80973F

|80973C| JMP.w CODE_80957C

CODE_80973F:
|80973F| JMP.w CODE_8095CD

;===================================================================================================

SomeParamCheck_809742:
|809742| PHA
|809743| ASL A
|809744| BCS .fail

|809746| ASL A
|809747| ASL A
|809748| ASL A
|809749| BCC .fail

|80974B| LDA.b #$01
|80974D| STA.w $1B90

.fail
|809750| PLA
|809751| RTS

;===================================================================================================

SomeParamCheck_809752:
|809752| PHA

|809753| CMP.b #$00
|809755| BEQ .fail

|809757| CMP.b #$FF
|809759| BEQ .fail

|80975B| CMP.b #$07
|80975D| BEQ .fail

|80975F| AND.b #$07
|809761| CMP.w $1B8F
|809764| BNE .fail

|809766| PLA
|809767| JSR SomeParamCheck_809742
|80976A| SEC
|80976B| RTS

.fail
|80976C| PLA
|80976D| CLC
|80976E| RTS

;===================================================================================================

ROUTINE_80976F:
|80976F| LDA.w $1BAB
|809772| BEQ .zero

|809774| DEC.w $1BAB

|809777| LDA.b #$04
|809779| STA.b $A8

|80977B| SEC
|80977C| RTS

.zero
|80977D| CLC
|80977E| RTS

;===================================================================================================

ROUTINE_80977F:
|80977F| LDA.w $1B92
|809782| BEQ CODE_80978B

|809784| LDA.w $1BAD
|809787| BNE CODE_80978B

|809789| CLC
|80978A| RTS

CODE_80978B:
|80978B| LDA.b #$00
|80978D| STA.w $1BA7
|809790| STA.w $1BA8
|809793| STA.w $1BA9
|809796| LDX.b #$07
|809798| LDA.w $1BA7
|80979B| CLC

CODE_80979C:
|80979C| ADC.w $0AB7,X
|80979F| DEX
|8097A0| BPL CODE_80979C

|8097A2| STA.w $1BA7
|8097A5| LDX.b #$07
|8097A7| LDA.w $1BA8
|8097AA| CLC

CODE_8097AB:
|8097AB| ADC.w $0AC7,X
|8097AE| DEX
|8097AF| BPL CODE_8097AB

|8097B1| STA.w $1BA8
|8097B4| LDX.b #$07
|8097B6| LDA.w $1BA9
|8097B9| CLC

CODE_8097BA:
|8097BA| ADC.w $0AD7,X
|8097BD| DEX
|8097BE| BPL CODE_8097BA

|8097C0| STA.w $1BA9
|8097C3| CLC
|8097C4| ADC.w $1BA8
|8097C7| ADC.w $1BA7
|8097CA| ADC.w $0AE0
|8097CD| STA.w $1BAA
|8097D0| CMP.b #$03
|8097D2| BCC CODE_8097F5

|8097D4| LDY.b #$00
|8097D6| LDX.b #$07

CODE_8097D8:
|8097D8| LDA.w $0AC7,X
|8097DB| BNE CODE_8097E5

CODE_8097DD:
|8097DD| DEX
|8097DE| BPL CODE_8097D8

|8097E0| TYA
|8097E1| BEQ CODE_8097F5

|8097E3| BNE CODE_809800

CODE_8097E5:
|8097E5| LDA.w $0AB7,X
|8097E8| BEQ CODE_8097DD

|8097EA| CLC
|8097EB| ADC.w $0AC7,X
|8097EE| CMP.b #$03
|8097F0| BCC CODE_8097DD

|8097F2| INY
|8097F3| BRA CODE_8097DD

CODE_8097F5:
|8097F5| LDA.b #$80
|8097F7| STA.w $1BAB
|8097FA| LDA.b #$04
|8097FC| STA.b $A8
|8097FE| SEC
|8097FF| RTS

CODE_809800:
|809800| CLC
|809801| RTS

;===================================================================================================

ROUTINE_809802:
|809802| LDA.w $146D
|809805| CMP.b #$1A
|809807| BEQ CODE_80980B

|809809| CLC
|80980A| RTS

CODE_80980B:
|80980B| LDY.w $1416
|80980E| LDA.w $147D
|809811| BEQ CODE_809826

|809813| LDA.w $0821,Y
|809816| CMP.b #$FF
|809818| BNE CODE_809820

CODE_80981A:
|80981A| LDA.b #$40
|80981C| STA.b $B0
|80981E| SEC
|80981F| RTS

CODE_809820:
|809820| LDA.b #$01
|809822| STA.b $B0
|809824| SEC
|809825| RTS

CODE_809826:
|809826| LDA.w $081F,Y
|809829| CMP.b #$FF
|80982B| BEQ CODE_80981A

|80982D| LDA.b #$02
|80982F| STA.b $B0
|809831| SEC
|809832| RTS

;===================================================================================================

ROUTINE_809833:
|809833| LDA.w $1B91
|809836| BEQ CODE_80983A

|809838| CLC
|809839| RTS

CODE_80983A:
|80983A| LDA.w $1B92
|80983D| BEQ CODE_809841

|80983F| CLC
|809840| RTS

CODE_809841:
|809841| LDA.w $1AD4
|809844| BEQ CODE_809848

|809846| CLC
|809847| RTS

;---------------------------------------------------------------------------------------------------

CODE_809848:
|809848| LDA.w $1416
|80984B| PHA
|80984C| LDA.b #$01
|80984E| STA.w $1BA6

CODE_809851:
|809851| LDA.w $1416
|809854| CLC
|809855| ADC.b #$F0
|809857| STA.w $1416
|80985A| TAY
|80985B| JSR ROUTINE_80989D
|80985E| BCS CODE_809870

|809860| INC.w $1BA6
|809863| LDA.w $1BA6
|809866| CMP.b #$0A
|809868| BNE CODE_809851

|80986A| PLA
|80986B| STA.w $1416
|80986E| CLC
|80986F| RTS

CODE_809870:
|809870| STA.w $1B91
|809873| LDX.w $1BA6
|809876| LDA.l UNREACH_809B5A,X
|80987A| ORA.w $1B91
|80987D| STA.w $1B91
|809880| BMI CODE_809892

|809882| LDA.w $147D
|809885| BEQ CODE_809897

CODE_809887:
|809887| LDA.w $1B91
|80988A| CLC
|80988B| ADC.b #$0A
|80988D| STA.w $1B91
|809890| BRA CODE_809897

CODE_809892:
|809892| LDA.w $147D
|809895| BEQ CODE_809887

CODE_809897:
|809897| PLA
|809898| STA.w $1416
|80989B| SEC
|80989C| RTS

;===================================================================================================

ROUTINE_80989D:
|80989D| LDA.w $0821,Y
|8098A0| BEQ CODE_8098A6

|8098A2| CMP.b #$FF
|8098A4| BNE CODE_8098A9

CODE_8098A6:
|8098A6| JMP.w CODE_8099F8

CODE_8098A9:
|8098A9| LDY.w $1416
|8098AC| LDA.b #$00
|8098AE| STA.w $1B90
|8098B1| LDA.w $0811,Y
|8098B4| BEQ CODE_8098EA

|8098B6| CMP.b #$FF
|8098B8| BEQ CODE_8098EA

|8098BA| JSR SomeParamCheck_809742
|8098BD| AND.b #$07
|8098BF| STA.w $1B8F
|8098C2| LDA.w $1416
|8098C5| CLC
|8098C6| ADC.b #$01
|8098C8| TAY
|8098C9| LDA.w $0821,Y
|8098CC| JSR SomeParamCheck_809752
|8098CF| BCC CODE_8098EA

|8098D1| LDA.w $0822,Y
|8098D4| JSR SomeParamCheck_809752
|8098D7| BCC CODE_8098EA

CODE_8098D9:
|8098D9| LDA.w $1B90
|8098DC| BEQ CODE_8098E5

|8098DE| SEC
|8098DF| LDY.w $1416
|8098E2| LDA.b #$00
|8098E4| RTS

CODE_8098E5:
|8098E5| CLC
|8098E6| LDY.w $1416
|8098E9| RTS

CODE_8098EA:
|8098EA| LDY.w $1416
|8098ED| LDA.b #$00
|8098EF| STA.w $1B90
|8098F2| LDA.w $0811,Y
|8098F5| BEQ CODE_809924

|8098F7| CMP.b #$FF
|8098F9| BEQ CODE_809924

|8098FB| JSR SomeParamCheck_809742
|8098FE| AND.b #$07
|809900| STA.w $1B8F
|809903| LDA.w $1416
|809906| CLC
|809907| ADC.b #$01
|809909| TAY
|80990A| LDA.w $0830,Y
|80990D| JSR SomeParamCheck_809752
|809910| BCC CODE_809924

|809912| LDA.w $0840,Y
|809915| JSR SomeParamCheck_809752
|809918| BCC CODE_809924

|80991A| LDA.w $0820,Y
|80991D| JSR SomeParamCheck_809752
|809920| BCS CODE_809924

|809922| BRA CODE_8098D9

CODE_809924:
|809924| LDY.w $1416
|809927| LDA.b #$00
|809929| STA.w $1B90
|80992C| LDA.w $0811,Y
|80992F| BEQ CODE_80995F

|809931| CMP.b #$FF
|809933| BEQ CODE_80995F

|809935| JSR SomeParamCheck_809742
|809938| AND.b #$07
|80993A| STA.w $1B8F
|80993D| LDA.w $1416
|809940| CLC
|809941| ADC.b #$01
|809943| TAY
|809944| LDA.w $0800,Y
|809947| JSR SomeParamCheck_809752
|80994A| BCC CODE_80995F

|80994C| LDA.w $0830,Y
|80994F| JSR SomeParamCheck_809752
|809952| BCC CODE_80995F

|809954| LDA.w $0820,Y
|809957| JSR SomeParamCheck_809752
|80995A| BCS CODE_80995F

|80995C| JMP.w CODE_8098D9

CODE_80995F:
|80995F| LDY.w $1416
|809962| LDA.b #$00
|809964| STA.w $1B90
|809967| LDA.w $0821,Y
|80996A| BEQ CODE_809992

|80996C| CMP.b #$FF
|80996E| BEQ CODE_809992

|809970| JSR SomeParamCheck_809742
|809973| AND.b #$07
|809975| STA.w $1B8F
|809978| LDA.w $1416
|80997B| CLC
|80997C| ADC.b #$01
|80997E| TAY
|80997F| LDA.w $0810,Y
|809982| JSR SomeParamCheck_809752
|809985| BCC CODE_809992

|809987| LDA.w $0811,Y
|80998A| JSR SomeParamCheck_809752
|80998D| BCC CODE_809992

|80998F| JMP.w CODE_8098D9

CODE_809992:
|809992| LDY.w $1416
|809995| LDA.b #$00
|809997| STA.w $1B90
|80999A| LDA.w $0821,Y
|80999D| BEQ CODE_8099C5

|80999F| CMP.b #$FF
|8099A1| BEQ CODE_8099C5

|8099A3| JSR SomeParamCheck_809742
|8099A6| AND.b #$07
|8099A8| STA.w $1B8F
|8099AB| LDA.w $1416
|8099AE| CLC
|8099AF| ADC.b #$01
|8099B1| TAY
|8099B2| LDA.w $082E,Y
|8099B5| JSR SomeParamCheck_809752
|8099B8| BCC CODE_8099C5

|8099BA| LDA.w $0830,Y
|8099BD| JSR SomeParamCheck_809752
|8099C0| BCC CODE_8099C5

|8099C2| JMP.w CODE_8098D9

CODE_8099C5:
|8099C5| LDY.w $1416
|8099C8| LDA.b #$00
|8099CA| STA.w $1B90
|8099CD| LDA.w $0821,Y
|8099D0| BEQ CODE_8099F8

|8099D2| CMP.b #$FF
|8099D4| BEQ CODE_8099F8

|8099D6| JSR SomeParamCheck_809742
|8099D9| AND.b #$07
|8099DB| STA.w $1B8F
|8099DE| LDA.w $1416
|8099E1| CLC
|8099E2| ADC.b #$01
|8099E4| TAY
|8099E5| LDA.w $0810,Y
|8099E8| JSR SomeParamCheck_809752
|8099EB| BCC CODE_8099F8

|8099ED| LDA.w $080E,Y
|8099F0| JSR SomeParamCheck_809752
|8099F3| BCC CODE_8099F8

|8099F5| JMP.w CODE_8098D9

CODE_8099F8:
|8099F8| LDY.w $1416
|8099FB| LDA.w $081F,Y
|8099FE| BEQ CODE_809A04

|809A00| CMP.b #$FF
|809A02| BNE CODE_809A06

CODE_809A04:
|809A04| BRA CODE_809A42

CODE_809A06:
|809A06| LDY.w $1416
|809A09| LDA.b #$00
|809A0B| STA.w $1B90
|809A0E| LDA.w $080F,Y
|809A11| BEQ CODE_809A42

|809A13| CMP.b #$FF
|809A15| BEQ CODE_809A42

|809A17| JSR SomeParamCheck_809742
|809A1A| AND.b #$07
|809A1C| STA.w $1B8F
|809A1F| LDA.w $1416
|809A22| CLC
|809A23| ADC.b #$FF
|809A25| TAY
|809A26| LDA.w $081F,Y
|809A29| JSR SomeParamCheck_809752
|809A2C| BCC CODE_809A47

|809A2E| LDA.w $081E,Y
|809A31| JSR SomeParamCheck_809752
|809A34| BCC CODE_809A47

CODE_809A36:
|809A36| LDA.w $1B90
|809A39| BEQ CODE_809A42

|809A3B| SEC
|809A3C| LDY.w $1416
|809A3F| LDA.b #$80
|809A41| RTS

CODE_809A42:
|809A42| CLC
|809A43| LDY.w $1416
|809A46| RTS

CODE_809A47:
|809A47| LDY.w $1416
|809A4A| LDA.b #$00
|809A4C| STA.w $1B90
|809A4F| LDA.w $080F,Y
|809A52| BEQ CODE_809A81

|809A54| CMP.b #$FF
|809A56| BEQ CODE_809A81

|809A58| JSR SomeParamCheck_809742
|809A5B| AND.b #$07
|809A5D| STA.w $1B8F
|809A60| LDA.w $1416
|809A63| CLC
|809A64| ADC.b #$FF
|809A66| TAY
|809A67| LDA.w $0830,Y
|809A6A| JSR SomeParamCheck_809752
|809A6D| BCC CODE_809A81

|809A6F| LDA.w $0840,Y
|809A72| JSR SomeParamCheck_809752
|809A75| BCC CODE_809A81

|809A77| LDA.w $0820,Y
|809A7A| JSR SomeParamCheck_809752
|809A7D| BCS CODE_809A81

|809A7F| BRA CODE_809A36

CODE_809A81:
|809A81| LDY.w $1416
|809A84| LDA.b #$00
|809A86| STA.w $1B90
|809A89| LDA.w $080F,Y
|809A8C| BEQ CODE_809ABC

|809A8E| CMP.b #$FF
|809A90| BEQ CODE_809ABC

|809A92| JSR SomeParamCheck_809742
|809A95| AND.b #$07
|809A97| STA.w $1B8F
|809A9A| LDA.w $1416
|809A9D| CLC
|809A9E| ADC.b #$FF
|809AA0| TAY
|809AA1| LDA.w $0800,Y
|809AA4| JSR SomeParamCheck_809752
|809AA7| BCC CODE_809ABC

|809AA9| LDA.w $0830,Y
|809AAC| JSR SomeParamCheck_809752
|809AAF| BCC CODE_809ABC

|809AB1| LDA.w $0820,Y
|809AB4| JSR SomeParamCheck_809752
|809AB7| BCS CODE_809ABC

|809AB9| JMP.w CODE_809A36

CODE_809ABC:
|809ABC| LDY.w $1416
|809ABF| LDA.b #$00
|809AC1| STA.w $1B90
|809AC4| LDA.w $081F,Y
|809AC7| BEQ CODE_809AEF

|809AC9| CMP.b #$FF
|809ACB| BEQ CODE_809AEF

|809ACD| JSR SomeParamCheck_809742
|809AD0| AND.b #$07
|809AD2| STA.w $1B8F
|809AD5| LDA.w $1416
|809AD8| CLC
|809AD9| ADC.b #$FF
|809ADB| TAY
|809ADC| LDA.w $0810,Y
|809ADF| JSR SomeParamCheck_809752
|809AE2| BCC CODE_809AEF

|809AE4| LDA.w $080F,Y
|809AE7| JSR SomeParamCheck_809752
|809AEA| BCC CODE_809AEF

|809AEC| JMP.w CODE_809A36

CODE_809AEF:
|809AEF| LDY.w $1416
|809AF2| LDA.b #$00
|809AF4| STA.w $1B90
|809AF7| LDA.w $081F,Y
|809AFA| BEQ CODE_809B22

|809AFC| CMP.b #$FF
|809AFE| BEQ CODE_809B22

|809B00| JSR SomeParamCheck_809742
|809B03| AND.b #$07
|809B05| STA.w $1B8F
|809B08| LDA.w $1416
|809B0B| CLC
|809B0C| ADC.b #$FF
|809B0E| TAY
|809B0F| LDA.w $0830,Y
|809B12| JSR SomeParamCheck_809752
|809B15| BCC CODE_809B22

|809B17| LDA.w $0832,Y
|809B1A| JSR SomeParamCheck_809752
|809B1D| BCC CODE_809B22

|809B1F| JMP.w CODE_809A36

CODE_809B22:
|809B22| LDY.w $1416
|809B25| LDA.b #$00
|809B27| STA.w $1B90
|809B2A| LDA.w $081F,Y
|809B2D| BEQ CODE_809B55

|809B2F| CMP.b #$FF
|809B31| BEQ CODE_809B55

|809B33| JSR SomeParamCheck_809742
|809B36| AND.b #$07
|809B38| STA.w $1B8F
|809B3B| LDA.w $1416
|809B3E| CLC
|809B3F| ADC.b #$FF
|809B41| TAY
|809B42| LDA.w $0810,Y
|809B45| JSR SomeParamCheck_809752
|809B48| BCC CODE_809B55

|809B4A| LDA.w $0812,Y
|809B4D| JSR SomeParamCheck_809752
|809B50| BCC CODE_809B55

|809B52| JMP.w CODE_809A36

CODE_809B55:
|809B55| CLC
|809B56| LDY.w $1416
|809B59| RTS

UNREACH_809B5A:
|809B5A| db $00,$0E,$1C,$26,$34,$3D,$46,$52
|809B62| db $5C,$66

;===================================================================================================

ROUTINE_809B64:
|809B64| LDX.b #$00
|809B66| LDY.w $1416
|809B69| LDA.w $1B91
|809B6C| AND.b #$7F
|809B6E| BNE CODE_809B75

|809B70| STA.w $1B91
|809B73| CLC
|809B74| RTS

CODE_809B75:
|809B75| DEC.w $1B91
|809B78| LDA.w $1B91
|809B7B| AND.b #$7F
|809B7D| BEQ CODE_809BAC

|809B7F| LDA.w $1B91
|809B82| BMI CODE_809B98

|809B84| LDA.w $1ADA
|809B87| CMP.b #$FF
|809B89| BNE CODE_809B92

|809B8B| LDA.b #$00
|809B8D| STA.w $1B91
|809B90| CLC
|809B91| RTS

CODE_809B92:
|809B92| LDA.b #$01
|809B94| STA.b $A8
|809B96| SEC
|809B97| RTS

CODE_809B98:
|809B98| LDA.w $1AD8
|809B9B| CMP.b #$FF
|809B9D| BNE CODE_809BA6

|809B9F| LDA.b #$00
|809BA1| STA.w $1B91
|809BA4| CLC
|809BA5| RTS

CODE_809BA6:
|809BA6| LDA.b #$02
|809BA8| STA.b $A8
|809BAA| SEC
|809BAB| RTS

CODE_809BAC:
|809BAC| LDA.w $1B91
|809BAF| BMI CODE_809BCC

|809BB1| LDA.w $1ADA
|809BB4| BEQ CODE_809BC5

|809BB6| CMP.b #$FF
|809BB8| BEQ CODE_809BC5

|809BBA| LDA.b #$80
|809BBC| STA.b $B0
|809BBE| LDA.b #$00
|809BC0| STA.w $1B91
|809BC3| SEC
|809BC4| RTS

CODE_809BC5:
|809BC5| LDA.b #$00
|809BC7| STA.w $1B91
|809BCA| CLC
|809BCB| RTS

CODE_809BCC:
|809BCC| LDA.w $1AD8
|809BCF| BEQ CODE_809BE0

|809BD1| CMP.b #$FF
|809BD3| BEQ CODE_809BE0

|809BD5| LDA.b #$80
|809BD7| STA.b $B0
|809BD9| LDA.b #$00
|809BDB| STA.w $1B91
|809BDE| SEC
|809BDF| RTS

CODE_809BE0:
|809BE0| LDA.b #$00
|809BE2| STA.w $1B91
|809BE5| CLC
|809BE6| RTS

;===================================================================================================

ROUTINE_809BE7:
|809BE7| LDA.b #$00
|809BE9| STA.w $1BAC
|809BEC| LDX.b #$00
|809BEE| LDY.w $1416
|809BF1| LDA.w $1AD4
|809BF4| BNE CODE_809BFA

|809BF6| JSR ROUTINE_809D50
|809BF9| RTS

CODE_809BFA:
|809BFA| LDA.b #$00
|809BFC| STA.w $1B90
|809BFF| LDA.w $1AD4
|809C02| JSR SomeParamCheck_809742
|809C05| AND.b #$07
|809C07| STA.w $1B8F
|809C0A| LDA.w $1B90
|809C0D| STA.w $1BA5
|809C10| JSR ROUTINE_809C7F
|809C13| BCC CODE_809C16

|809C15| RTS

CODE_809C16:
|809C16| LDA.w $0821,Y
|809C19| BNE CODE_809C30

|809C1B| LDA.w $0831,Y
|809C1E| BEQ CODE_809C7E

|809C20| LDA.b #$01
|809C22| JSR ROUTINE_80A0AD
|809C25| BCC CODE_809C4A

CODE_809C27:
|809C27| LDA.w $1B90
|809C2A| BEQ CODE_809C7E

|809C2C| JSR ROUTINE_80A2A1
|809C2F| RTS

CODE_809C30:
|809C30| LDA.w $0811,Y
|809C33| BNE CODE_809C3E

|809C35| LDA.b #$F1
|809C37| JSR ROUTINE_80A0AD
|809C3A| BCC CODE_809C4A

|809C3C| BCS CODE_809C27

CODE_809C3E:
|809C3E| LDA.w $0801,Y
|809C41| BNE CODE_809C4A

|809C43| LDA.b #$E1
|809C45| JSR ROUTINE_80A0AD
|809C48| BCS CODE_809C27

CODE_809C4A:
|809C4A| LDA.w $081F,Y
|809C4D| BNE CODE_809C64

|809C4F| LDA.w $082F,Y
|809C52| BEQ CODE_809C7E

|809C54| LDA.b #$FF
|809C56| JSR ROUTINE_809FEA
|809C59| BCC CODE_809C7E

CODE_809C5B:
|809C5B| LDA.w $1B90
|809C5E| BEQ CODE_809C7E

|809C60| JSR ROUTINE_80A295
|809C63| RTS

CODE_809C64:
|809C64| LDA.w $080F,Y
|809C67| BNE CODE_809C72

|809C69| LDA.b #$EF
|809C6B| JSR ROUTINE_809FEA
|809C6E| BCC CODE_809C7E

|809C70| BCS CODE_809C5B

CODE_809C72:
|809C72| LDA.w $07FF,Y
|809C75| BNE CODE_809C7E

|809C77| LDA.b #$DF
|809C79| JSR ROUTINE_809FEA
|809C7C| BCS CODE_809C5B

CODE_809C7E:
|809C7E| RTS

;===================================================================================================

ROUTINE_809C7F:
|809C7F| LDA.w $0830,Y
|809C82| BNE CODE_809C8B

|809C84| TYA
|809C85| CLC
|809C86| ADC.b #$10
|809C88| TAY
|809C89| BRA ROUTINE_809C7F

CODE_809C8B:
|809C8B| LDA.w $1BA5
|809C8E| STA.w $1B90
|809C91| LDA.w $081F,Y
|809C94| JSR SomeParamCheck_809752
|809C97| BCC CODE_809CAE

|809C99| LDA.w $0821,Y
|809C9C| JSR SomeParamCheck_809752
|809C9F| BCC CODE_809CAE

CODE_809CA1:
|809CA1| LDA.w $1B90
|809CA4| BNE CODE_809CA8

|809CA6| CLC
|809CA7| RTS

CODE_809CA8:
|809CA8| LDA.b #$40
|809CAA| STA.b $AF
|809CAC| SEC
|809CAD| RTS

CODE_809CAE:
|809CAE| LDA.w $1BA5
|809CB1| STA.w $1B90
|809CB4| LDA.w $07FE,Y
|809CB7| JSR SomeParamCheck_809752
|809CBA| BCC CODE_809CC4

|809CBC| LDA.w $080F,Y
|809CBF| JSR SomeParamCheck_809752
|809CC2| BCS CODE_809CA1

CODE_809CC4:
|809CC4| LDA.w $1BA5
|809CC7| STA.w $1B90
|809CCA| LDA.w $0802,Y
|809CCD| JSR SomeParamCheck_809752
|809CD0| BCC CODE_809CDA

|809CD2| LDA.w $0811,Y
|809CD5| JSR SomeParamCheck_809752
|809CD8| BCS CODE_809CA1

CODE_809CDA:
|809CDA| LDA.w $1BA5
|809CDD| STA.w $1B90
|809CE0| LDA.w $0831,Y
|809CE3| JSR SomeParamCheck_809752
|809CE6| BCC CODE_809CF0

|809CE8| LDA.w $0842,Y
|809CEB| JSR SomeParamCheck_809752
|809CEE| BCS CODE_809CA1

CODE_809CF0:
|809CF0| LDA.w $1BA5
|809CF3| STA.w $1B90
|809CF6| LDA.w $082F,Y
|809CF9| JSR SomeParamCheck_809752
|809CFC| BCC CODE_809D06

|809CFE| LDA.w $083E,Y
|809D01| JSR SomeParamCheck_809752
|809D04| BCS CODE_809CA1

CODE_809D06:
|809D06| LDA.w $1BA5
|809D09| STA.w $1B90
|809D0C| LDA.w $081F,Y
|809D0F| JSR SomeParamCheck_809752
|809D12| BCC CODE_809D1C

|809D14| LDA.w $081E,Y
|809D17| JSR SomeParamCheck_809752
|809D1A| BCS CODE_809CA1

CODE_809D1C:
|809D1C| LDA.w $1BA5
|809D1F| STA.w $1B90
|809D22| LDA.w $0821,Y
|809D25| JSR SomeParamCheck_809752
|809D28| BCC CODE_809D35

|809D2A| LDA.w $0822,Y
|809D2D| JSR SomeParamCheck_809752
|809D30| BCC CODE_809D35

|809D32| JMP.w CODE_809CA1

CODE_809D35:
|809D35| LDA.w $1BA5
|809D38| STA.w $1B90
|809D3B| LDA.w $0830,Y
|809D3E| JSR SomeParamCheck_809752
|809D41| BCC CODE_809D4E

|809D43| LDA.w $0840,Y
|809D46| JSR SomeParamCheck_809752
|809D49| BCC CODE_809D4E

|809D4B| JMP.w CODE_809CA1

CODE_809D4E:
|809D4E| CLC
|809D4F| RTS

;===================================================================================================

ROUTINE_809D50:
|809D50| LDA.w $0821,Y
|809D53| BEQ CODE_809D59

|809D55| CMP.b #$FF
|809D57| BNE CODE_809D5C

CODE_809D59:
|809D59| JMP.w CODE_809E9A

CODE_809D5C:
|809D5C| LDY.w $1416
|809D5F| LDA.b #$00
|809D61| STA.w $1B90
|809D64| LDA.w $0811,Y
|809D67| BEQ CODE_809D9D

|809D69| CMP.b #$FF
|809D6B| BEQ CODE_809D9D

|809D6D| JSR SomeParamCheck_809742
|809D70| AND.b #$07
|809D72| STA.w $1B8F
|809D75| LDA.w $1416
|809D78| CLC
|809D79| ADC.b #$01
|809D7B| TAY
|809D7C| LDA.w $0821,Y
|809D7F| JSR SomeParamCheck_809752
|809D82| BCC CODE_809D9D

|809D84| LDA.w $0822,Y
|809D87| JSR SomeParamCheck_809752
|809D8A| BCC CODE_809D9D

CODE_809D8C:
|809D8C| LDA.w $1B90
|809D8F| BEQ CODE_809D99

|809D91| JSR ROUTINE_80A2BB
|809D94| LDA.b #$02
|809D96| JSR ROUTINE_80A2C9

CODE_809D99:
|809D99| LDY.w $1416
|809D9C| RTS

CODE_809D9D:
|809D9D| LDY.w $1416
|809DA0| LDA.b #$00
|809DA2| STA.w $1B90
|809DA5| LDA.w $0811,Y
|809DA8| BEQ CODE_809DCF

|809DAA| CMP.b #$FF
|809DAC| BEQ CODE_809DCF

|809DAE| JSR SomeParamCheck_809742
|809DB1| AND.b #$07
|809DB3| STA.w $1B8F
|809DB6| LDA.w $1416
|809DB9| CLC
|809DBA| ADC.b #$01
|809DBC| TAY
|809DBD| LDA.w $0830,Y
|809DC0| JSR SomeParamCheck_809752
|809DC3| BCC CODE_809DCF

|809DC5| LDA.w $0840,Y
|809DC8| JSR SomeParamCheck_809752
|809DCB| BCC CODE_809DCF

|809DCD| BRA CODE_809D8C

CODE_809DCF:
|809DCF| LDY.w $1416
|809DD2| LDA.b #$00
|809DD4| STA.w $1B90
|809DD7| LDA.w $0811,Y
|809DDA| BEQ CODE_809E01

|809DDC| CMP.b #$FF
|809DDE| BEQ CODE_809E01

|809DE0| JSR SomeParamCheck_809742
|809DE3| AND.b #$07
|809DE5| STA.w $1B8F
|809DE8| LDA.w $1416
|809DEB| CLC
|809DEC| ADC.b #$01
|809DEE| TAY
|809DEF| LDA.w $0800,Y
|809DF2| JSR SomeParamCheck_809752
|809DF5| BCC CODE_809E01

|809DF7| LDA.w $0830,Y
|809DFA| JSR SomeParamCheck_809752
|809DFD| BCC CODE_809E01

|809DFF| BRA CODE_809D8C

CODE_809E01:
|809E01| LDY.w $1416
|809E04| LDA.b #$00
|809E06| STA.w $1B90
|809E09| LDA.w $0821,Y
|809E0C| BEQ CODE_809E34

|809E0E| CMP.b #$FF
|809E10| BEQ CODE_809E34

|809E12| JSR SomeParamCheck_809742
|809E15| AND.b #$07
|809E17| STA.w $1B8F
|809E1A| LDA.w $1416
|809E1D| CLC
|809E1E| ADC.b #$01
|809E20| TAY
|809E21| LDA.w $0810,Y
|809E24| JSR SomeParamCheck_809752
|809E27| BCC CODE_809E34

|809E29| LDA.w $0811,Y
|809E2C| JSR SomeParamCheck_809752
|809E2F| BCC CODE_809E34

|809E31| JMP.w CODE_809D8C

CODE_809E34:
|809E34| LDY.w $1416
|809E37| LDA.b #$00
|809E39| STA.w $1B90
|809E3C| LDA.w $0821,Y
|809E3F| BEQ CODE_809E67

|809E41| CMP.b #$FF
|809E43| BEQ CODE_809E67

|809E45| JSR SomeParamCheck_809742
|809E48| AND.b #$07
|809E4A| STA.w $1B8F
|809E4D| LDA.w $1416
|809E50| CLC
|809E51| ADC.b #$01
|809E53| TAY
|809E54| LDA.w $0810,Y
|809E57| JSR SomeParamCheck_809752
|809E5A| BCC CODE_809E67

|809E5C| LDA.w $080E,Y
|809E5F| JSR SomeParamCheck_809752
|809E62| BCC CODE_809E67

|809E64| JMP.w CODE_809D8C

CODE_809E67:
|809E67| LDY.w $1416
|809E6A| LDA.b #$00
|809E6C| STA.w $1B90
|809E6F| LDA.w $0821,Y
|809E72| BEQ CODE_809E9A

|809E74| CMP.b #$FF
|809E76| BEQ CODE_809E9A

|809E78| JSR SomeParamCheck_809742
|809E7B| AND.b #$07
|809E7D| STA.w $1B8F
|809E80| LDA.w $1416
|809E83| CLC
|809E84| ADC.b #$01
|809E86| TAY
|809E87| LDA.w $080E,Y
|809E8A| JSR SomeParamCheck_809752
|809E8D| BCC CODE_809E9A

|809E8F| LDA.w $0800,Y
|809E92| JSR SomeParamCheck_809752
|809E95| BCC CODE_809E9A

|809E97| JMP.w CODE_809D8C

CODE_809E9A:
|809E9A| LDY.w $1416
|809E9D| LDA.w $081F,Y
|809EA0| BEQ CODE_809EA6

|809EA2| CMP.b #$FF
|809EA4| BNE CODE_809EA8

CODE_809EA6:
|809EA6| BRA CODE_809EE5

CODE_809EA8:
|809EA8| LDY.w $1416
|809EAB| LDA.b #$00
|809EAD| STA.w $1B90
|809EB0| LDA.w $080F,Y
|809EB3| BEQ CODE_809EE5

|809EB5| CMP.b #$FF
|809EB7| BEQ CODE_809EE5

|809EB9| JSR SomeParamCheck_809742
|809EBC| AND.b #$07
|809EBE| STA.w $1B8F
|809EC1| LDA.w $1416
|809EC4| CLC
|809EC5| ADC.b #$FF
|809EC7| TAY
|809EC8| LDA.w $081F,Y
|809ECB| JSR SomeParamCheck_809752
|809ECE| BCC CODE_809EE9

|809ED0| LDA.w $081E,Y
|809ED3| JSR SomeParamCheck_809752
|809ED6| BCC CODE_809EE9

CODE_809ED8:
|809ED8| LDA.w $1B90
|809EDB| BEQ CODE_809EE5

|809EDD| JSR ROUTINE_80A2AF
|809EE0| LDA.b #$01
|809EE2| JSR ROUTINE_80A2C9

CODE_809EE5:
|809EE5| LDY.w $1416
|809EE8| RTS

CODE_809EE9:
|809EE9| LDY.w $1416
|809EEC| LDA.b #$00
|809EEE| STA.w $1B90
|809EF1| LDA.w $080F,Y
|809EF4| BEQ CODE_809F1B

|809EF6| CMP.b #$FF
|809EF8| BEQ CODE_809F1B

|809EFA| JSR SomeParamCheck_809742
|809EFD| AND.b #$07
|809EFF| STA.w $1B8F
|809F02| LDA.w $1416
|809F05| CLC
|809F06| ADC.b #$FF
|809F08| TAY
|809F09| LDA.w $0830,Y
|809F0C| JSR SomeParamCheck_809752
|809F0F| BCC CODE_809F1B

|809F11| LDA.w $0840,Y
|809F14| JSR SomeParamCheck_809752
|809F17| BCC CODE_809F1B

|809F19| BRA CODE_809ED8

CODE_809F1B:
|809F1B| LDY.w $1416
|809F1E| LDA.b #$00
|809F20| STA.w $1B90
|809F23| LDA.w $080F,Y
|809F26| BEQ CODE_809F4D

|809F28| CMP.b #$FF
|809F2A| BEQ CODE_809F4D

|809F2C| JSR SomeParamCheck_809742
|809F2F| AND.b #$07
|809F31| STA.w $1B8F
|809F34| LDA.w $1416
|809F37| CLC
|809F38| ADC.b #$FF
|809F3A| TAY
|809F3B| LDA.w $0800,Y
|809F3E| JSR SomeParamCheck_809752
|809F41| BCC CODE_809F4D

|809F43| LDA.w $0830,Y
|809F46| JSR SomeParamCheck_809752
|809F49| BCC CODE_809F4D

|809F4B| BRA CODE_809ED8

CODE_809F4D:
|809F4D| LDY.w $1416
|809F50| LDA.b #$00
|809F52| STA.w $1B90
|809F55| LDA.w $081F,Y
|809F58| BEQ CODE_809F80

|809F5A| CMP.b #$FF
|809F5C| BEQ CODE_809F80

|809F5E| JSR SomeParamCheck_809742
|809F61| AND.b #$07
|809F63| STA.w $1B8F
|809F66| LDA.w $1416
|809F69| CLC
|809F6A| ADC.b #$FF
|809F6C| TAY
|809F6D| LDA.w $0810,Y
|809F70| JSR SomeParamCheck_809752
|809F73| BCC CODE_809F80

|809F75| LDA.w $080F,Y
|809F78| JSR SomeParamCheck_809752
|809F7B| BCC CODE_809F80

|809F7D| JMP.w CODE_809ED8

CODE_809F80:
|809F80| LDY.w $1416
|809F83| LDA.b #$00
|809F85| STA.w $1B90
|809F88| LDA.w $081F,Y
|809F8B| BEQ CODE_809FB3

|809F8D| CMP.b #$FF
|809F8F| BEQ CODE_809FB3

|809F91| JSR SomeParamCheck_809742
|809F94| AND.b #$07
|809F96| STA.w $1B8F
|809F99| LDA.w $1416
|809F9C| CLC
|809F9D| ADC.b #$FF
|809F9F| TAY
|809FA0| LDA.w $0810,Y
|809FA3| JSR SomeParamCheck_809752
|809FA6| BCC CODE_809FB3

|809FA8| LDA.w $0812,Y
|809FAB| JSR SomeParamCheck_809752
|809FAE| BCC CODE_809FB3

|809FB0| JMP.w CODE_809ED8

CODE_809FB3:
|809FB3| LDY.w $1416
|809FB6| LDA.b #$00
|809FB8| STA.w $1B90
|809FBB| LDA.w $081F,Y
|809FBE| BEQ CODE_809FE6

|809FC0| CMP.b #$FF
|809FC2| BEQ CODE_809FE6

|809FC4| JSR SomeParamCheck_809742
|809FC7| AND.b #$07
|809FC9| STA.w $1B8F
|809FCC| LDA.w $1416
|809FCF| CLC
|809FD0| ADC.b #$FF
|809FD2| TAY
|809FD3| LDA.w $0812,Y
|809FD6| JSR SomeParamCheck_809752
|809FD9| BCC CODE_809FE6

|809FDB| LDA.w $0800,Y
|809FDE| JSR SomeParamCheck_809752
|809FE1| BCC CODE_809FE6

|809FE3| JMP.w CODE_809ED8

CODE_809FE6:
|809FE6| LDY.w $1416
|809FE9| RTS

;===================================================================================================

ROUTINE_809FEA:
|809FEA| CLC
|809FEB| ADC.w $1416
|809FEE| TAY
|809FEF| LDA.w $1BA5
|809FF2| STA.w $1B90
|809FF5| LDA.w $0801,Y
|809FF8| JSR SomeParamCheck_809752
|809FFB| BCC CODE_80A009

|809FFD| LDA.w $0830,Y
|80A000| JSR SomeParamCheck_809752
|80A003| BCC CODE_80A009

|80A005| LDY.w $1416
|80A008| RTS

CODE_80A009:
|80A009| LDA.w $1BA5
|80A00C| STA.w $1B90
|80A00F| LDA.w $081F,Y
|80A012| JSR SomeParamCheck_809752
|80A015| BCC CODE_80A023

|80A017| LDA.w $081E,Y
|80A01A| JSR SomeParamCheck_809752
|80A01D| BCC CODE_80A023

|80A01F| LDY.w $1416
|80A022| RTS

CODE_80A023:
|80A023| LDA.w $1BA5
|80A026| STA.w $1B90
|80A029| LDA.w $0830,Y
|80A02C| JSR SomeParamCheck_809752
|80A02F| BCC CODE_80A03D

|80A031| LDA.w $0840,Y
|80A034| JSR SomeParamCheck_809752
|80A037| BCC CODE_80A03D

|80A039| LDY.w $1416
|80A03C| RTS

CODE_80A03D:
|80A03D| LDA.w $1BA5
|80A040| STA.w $1B90
|80A043| LDA.w $080F,Y
|80A046| JSR SomeParamCheck_809752
|80A049| BCC CODE_80A057

|80A04B| LDA.w $07FE,Y
|80A04E| JSR SomeParamCheck_809752
|80A051| BCC CODE_80A057

|80A053| LDY.w $1416
|80A056| RTS

CODE_80A057:
|80A057| LDA.w $1BA5
|80A05A| STA.w $1B90
|80A05D| LDA.w $082F,Y
|80A060| JSR SomeParamCheck_809752
|80A063| BCC CODE_80A071

|80A065| LDA.w $083E,Y
|80A068| JSR SomeParamCheck_809752
|80A06B| BCC CODE_80A071

|80A06D| LDY.w $1416
|80A070| RTS

CODE_80A071:
|80A071| LDA.w $1BA5
|80A074| STA.w $1B90
|80A077| LDA.w $080F,Y
|80A07A| JSR SomeParamCheck_809752
|80A07D| BCC CODE_80A08B

|80A07F| LDA.w $0831,Y
|80A082| JSR SomeParamCheck_809752
|80A085| BCC CODE_80A08B

|80A087| LDY.w $1416
|80A08A| RTS

CODE_80A08B:
|80A08B| LDA.w $0830,Y
|80A08E| BNE CODE_80A0A8

|80A090| LDA.w $1BA5
|80A093| STA.w $1B90
|80A096| LDA.w $0831,Y
|80A099| JSR SomeParamCheck_809752
|80A09C| BCC CODE_80A0A8

|80A09E| LDA.w $0832,Y
|80A0A1| JSR SomeParamCheck_809752
|80A0A4| LDY.w $1416
|80A0A7| RTS

CODE_80A0A8:
|80A0A8| LDY.w $1416
|80A0AB| CLC
|80A0AC| RTS

;===================================================================================================

ROUTINE_80A0AD:
|80A0AD| CLC
|80A0AE| ADC.w $1416
|80A0B1| TAY
|80A0B2| LDA.w $1BA5
|80A0B5| STA.w $1B90
|80A0B8| LDA.w $07FF,Y
|80A0BB| JSR SomeParamCheck_809752
|80A0BE| BCC CODE_80A0CC

|80A0C0| LDA.w $0830,Y
|80A0C3| JSR SomeParamCheck_809752
|80A0C6| BCC CODE_80A0CC

|80A0C8| LDY.w $1416
|80A0CB| RTS

CODE_80A0CC:
|80A0CC| LDA.w $1BA5
|80A0CF| STA.w $1B90
|80A0D2| LDA.w $0821,Y
|80A0D5| JSR SomeParamCheck_809752
|80A0D8| BCC CODE_80A0E6

|80A0DA| LDA.w $0822,Y
|80A0DD| JSR SomeParamCheck_809752
|80A0E0| BCC CODE_80A0E6

|80A0E2| LDY.w $1416
|80A0E5| RTS

CODE_80A0E6:
|80A0E6| LDA.w $1BA5
|80A0E9| STA.w $1B90
|80A0EC| LDA.w $0830,Y
|80A0EF| JSR SomeParamCheck_809752
|80A0F2| BCC CODE_80A100

|80A0F4| LDA.w $0840,Y
|80A0F7| JSR SomeParamCheck_809752
|80A0FA| BCC CODE_80A100

|80A0FC| LDY.w $1416
|80A0FF| RTS

CODE_80A100:
|80A100| LDA.w $1BA5
|80A103| STA.w $1B90
|80A106| LDA.w $0811,Y
|80A109| JSR SomeParamCheck_809752
|80A10C| BCC CODE_80A11A

|80A10E| LDA.w $0802,Y
|80A111| JSR SomeParamCheck_809752
|80A114| BCC CODE_80A11A

|80A116| LDY.w $1416
|80A119| RTS

CODE_80A11A:
|80A11A| LDA.w $1BA5
|80A11D| STA.w $1B90
|80A120| LDA.w $0831,Y
|80A123| JSR SomeParamCheck_809752
|80A126| BCC CODE_80A134

|80A128| LDA.w $0842,Y
|80A12B| JSR SomeParamCheck_809752
|80A12E| BCC CODE_80A134

|80A130| LDY.w $1416
|80A133| RTS

CODE_80A134:
|80A134| LDA.w $1BA5
|80A137| STA.w $1B90
|80A13A| LDA.w $0811,Y
|80A13D| JSR SomeParamCheck_809752
|80A140| BCC CODE_80A14E

|80A142| LDA.w $082F,Y
|80A145| JSR SomeParamCheck_809752
|80A148| BCC CODE_80A14E

|80A14A| LDY.w $1416
|80A14D| RTS

CODE_80A14E:
|80A14E| LDA.w $0830,Y
|80A151| BNE CODE_80A16B

|80A153| LDA.w $1BA5
|80A156| STA.w $1B90
|80A159| LDA.w $082F,Y
|80A15C| JSR SomeParamCheck_809752
|80A15F| BCC CODE_80A16B

|80A161| LDA.w $082E,Y
|80A164| JSR SomeParamCheck_809752
|80A167| LDY.w $1416
|80A16A| RTS

CODE_80A16B:
|80A16B| LDY.w $1416
|80A16E| CLC
|80A16F| RTS

;===================================================================================================

ROUTINE_80A170:
|80A170| LDA.b #$01
|80A172| STA.w $1BAC
|80A175| LDA.w $1B92
|80A178| BEQ CODE_80A17B

|80A17A| RTS

CODE_80A17B:
|80A17B| LDA.b #$00
|80A17D| STA.w $1B93
|80A180| LDX.b #$00
|80A182| LDY.w $1416
|80A185| LDA.w $1AD4
|80A188| BEQ CODE_80A18D

|80A18A| JMP.w ROUTINE_80A224

CODE_80A18D:
|80A18D| JSR ROUTINE_80A37C
|80A190| BMI CODE_80A1C3

|80A192| LDA.w $147D
|80A195| BEQ .exit

CODE_80A197:
|80A197| LDA.w $081F,Y
|80A19A| BNE CODE_80A1A9

|80A19C| JSR ROUTINE_80A200
|80A19F| BCS CODE_80A1BA

|80A1A1| LDA.b #$02
|80A1A3| JSR ROUTINE_80A2C9
|80A1A6| DEY
|80A1A7| BRA CODE_80A197

CODE_80A1A9:
|80A1A9| CMP.b #$FF
|80A1AB| BEQ CODE_80A1F4

|80A1AD| JSR ROUTINE_80A37C
|80A1B0| CMP.b #$10
|80A1B2| JSR ROUTINE_80A295
|80A1B5| RTS

;===================================================================================================

#ROUTINE_80A1B6:
|80A1B6| JSR ROUTINE_80A2AF
|80A1B9| RTS

CODE_80A1BA:
|80A1BA| JSR ROUTINE_80A295
|80A1BD| LDA.b #$01
|80A1BF| JSR ROUTINE_80A2C9
|80A1C2| RTS

CODE_80A1C3:
|80A1C3| LDA.w $147D
|80A1C6| BNE .exit

|80A1C8| LDA.w $0821,Y
|80A1CB| BNE CODE_80A1DA

|80A1CD| JSR ROUTINE_80A212
|80A1D0| BCS CODE_80A1EB

|80A1D2| LDA.b #$01
|80A1D4| JSR ROUTINE_80A2C9
|80A1D7| INY
|80A1D8| BRA CODE_80A1C3

CODE_80A1DA:
|80A1DA| CMP.b #$FF
|80A1DC| BEQ CODE_80A1FA

|80A1DE| JSR ROUTINE_80A37C
|80A1E1| CMP.b #$10
|80A1E3| JSR ROUTINE_80A2A1

.exit
|80A1E6| RTS

;===================================================================================================

#ROUTINE_80A1E7:
|80A1E7| JSR ROUTINE_80A2BB
|80A1EA| RTS

CODE_80A1EB:
|80A1EB| JSR ROUTINE_80A2A1
|80A1EE| LDA.b #$02
|80A1F0| JSR ROUTINE_80A2C9
|80A1F3| RTS

CODE_80A1F4:
|80A1F4| LDA.b #$01
|80A1F6| JSR ROUTINE_80A2C9
|80A1F9| RTS

CODE_80A1FA:
|80A1FA| LDA.b #$02
|80A1FC| JSR ROUTINE_80A2C9
|80A1FF| RTS

;===================================================================================================

ROUTINE_80A200:
|80A200| LDA.w $082F,Y
|80A203| BEQ .fail

|80A205| CMP.b #$FF
|80A207| BEQ .fail

|80A209| JSR ROUTINE_80A37C
|80A20C| BMI .fail

|80A20E| SEC
|80A20F| RTS

.fail
|80A210| CLC
|80A211| RTS

;===================================================================================================

ROUTINE_80A212:
|80A212| LDA.w $0831,Y
|80A215| BEQ .fail

|80A217| CMP.b #$FF
|80A219| BEQ .fail

|80A21B| JSR ROUTINE_80A37C
|80A21E| BMI .fail

|80A220| SEC
|80A221| RTS

.fail
|80A222| CLC
|80A223| RTS

;===================================================================================================

ROUTINE_80A224:
|80A224| LDA.w $147D
|80A227| BEQ CODE_80A25F

CODE_80A229:
|80A229| LDA.w $081F,Y
|80A22C| BNE CODE_80A236

|80A22E| LDA.b #$02
|80A230| JSR ROUTINE_80A2C9
|80A233| DEY
|80A234| BRA CODE_80A229

CODE_80A236:
|80A236| LDA.w $080F,Y
|80A239| BEQ CODE_80A24E

|80A23B| LDA.w $07FF,Y
|80A23E| BEQ CODE_80A24E

|80A240| LDA.b #$01
|80A242| JSR ROUTINE_80A2C9
|80A245| JSR ROUTINE_80A2AB
|80A248| LDA.b #$02
|80A24A| JSR ROUTINE_80A2C9
|80A24D| RTS

CODE_80A24E:
|80A24E| JSR ROUTINE_80A2AB
|80A251| RTS

;===================================================================================================

ROUTINE_80A252:
|80A252| TXA
|80A253| BEQ .zero

|80A255| DEX

.zero
|80A256| JSR ROUTINE_80A2AB
|80A259| LDA.b #$01
|80A25B| JSR ROUTINE_80A2C9
|80A25E| RTS

;===================================================================================================

CODE_80A25F:
|80A25F| LDA.w $0821,Y
|80A262| BNE CODE_80A26C

|80A264| LDA.b #$01
|80A266| JSR ROUTINE_80A2C9
|80A269| INY
|80A26A| BRA CODE_80A25F

CODE_80A26C:
|80A26C| LDA.w $0811,Y
|80A26F| BEQ CODE_80A284

|80A271| LDA.w $0801,Y
|80A274| BEQ CODE_80A284

|80A276| LDA.b #$02
|80A278| JSR ROUTINE_80A2C9
|80A27B| JSR ROUTINE_80A2AB
|80A27E| LDA.b #$01
|80A280| JSR ROUTINE_80A2C9
|80A283| RTS

CODE_80A284:
|80A284| JSR ROUTINE_80A2AB
|80A287| RTS

;===================================================================================================

ROUTINE_80A288:
|80A288| TXA
|80A289| BEQ CODE_80A28C

|80A28B| DEX

CODE_80A28C:
|80A28C| JSR ROUTINE_80A2AB
|80A28F| LDA.b #$02
|80A291| JSR ROUTINE_80A2C9
|80A294| RTS

;===================================================================================================

ROUTINE_80A295:
|80A295| LDA.w $147D
|80A298| BNE ROUTINE_80A2AB

|80A29A| LDA.b #$02
|80A29C| JSR ROUTINE_80A2C9
|80A29F| BRA ROUTINE_80A2AB

;===================================================================================================

ROUTINE_80A2A1:
|80A2A1| LDA.w $147D
|80A2A4| BEQ ROUTINE_80A2AB

|80A2A6| LDA.b #$01
|80A2A8| JSR ROUTINE_80A2C9

ROUTINE_80A2AB:
|80A2AB| LDA.b #$80
|80A2AD| BRA CODE_80A2D0

;===================================================================================================

ROUTINE_80A2AF:
|80A2AF| LDA.w $147D
|80A2B2| BNE CODE_80A2C5

|80A2B4| LDA.b #$02
|80A2B6| JSR ROUTINE_80A2C9
|80A2B9| BRA CODE_80A2C5

;===================================================================================================

ROUTINE_80A2BB:
|80A2BB| LDA.w $147D
|80A2BE| BEQ CODE_80A2C5

|80A2C0| LDA.b #$01
|80A2C2| JSR ROUTINE_80A2C9

CODE_80A2C5:
|80A2C5| LDA.b #$40
|80A2C7| BRA CODE_80A2D0

;===================================================================================================

ROUTINE_80A2C9:
|80A2C9| PHA
|80A2CA| LDA.b #$00
|80A2CC| STA.w $1BA4
|80A2CF| PLA

CODE_80A2D0:
|80A2D0| STA.w $1B94,X
|80A2D3| INX
|80A2D4| LDA.b #$FF
|80A2D6| STA.w $1B94,X
|80A2D9| LDA.b #$01
|80A2DB| STA.w $1B92
|80A2DE| LDA.b #$00
|80A2E0| STA.w $1B93
|80A2E3| STA.w $1BAB
|80A2E6| LDA.w $1BAC
|80A2E9| STA.w $1BAD
|80A2EC| RTS

;===================================================================================================

ROUTINE_80A2ED:
|80A2ED| LDY.w $1416
|80A2F0| LDA.w $1B92
|80A2F3| BNE CODE_80A2F6

|80A2F5| RTS

CODE_80A2F6:
|80A2F6| LDA.w $1AC0
|80A2F9| AND.b #$82
|80A2FB| BEQ CODE_80A2FE

|80A2FD| RTS

CODE_80A2FE:
|80A2FE| LDX.w $1B93
|80A301| LDA.w $1B94,X
|80A304| CMP.b #$FF
|80A306| BNE CODE_80A30E

|80A308| LDA.b #$00
|80A30A| STA.w $1B92
|80A30D| RTS

CODE_80A30E:
|80A30E| INC.w $1B93
|80A311| AND.b #$03
|80A313| BEQ CODE_80A321

|80A315| LDA.b #$00
|80A317| STA.b $AF
|80A319| LDA.w $1B94,X
|80A31C| AND.b #$03
|80A31E| STA.b $B0
|80A320| RTS

CODE_80A321:
|80A321| LDA.w $1B94,X
|80A324| AND.b #$80
|80A326| BEQ CODE_80A331

|80A328| LDA.b #$80
|80A32A| STA.b $AF
|80A32C| LDA.b #$00
|80A32E| STA.b $B0
|80A330| RTS

CODE_80A331:
|80A331| LDA.w $1B94,X
|80A334| AND.b #$40
|80A336| BEQ CODE_80A341

|80A338| LDA.b #$00
|80A33A| STA.b $AF
|80A33C| LDA.b #$80
|80A33E| STA.b $B0
|80A340| RTS

CODE_80A341:
|80A341| LDA.w $1B94,X
|80A344| AND.b #$20
|80A346| BEQ CODE_80A351

|80A348| LDA.b #$00
|80A34A| STA.b $AF
|80A34C| LDA.b #$40
|80A34E| STA.b $B0
|80A350| RTS

CODE_80A351:
|80A351| RTS

;===================================================================================================

ROUTINE_80A352:
|80A352| PHP

|80A353| SEP #$30

|80A355| LDX.b #$00

.next
|80A357| LDA.l UNREACH_80A36D,X
|80A35B| CLC
|80A35C| ADC.w $1416
|80A35F| TAY

|80A360| LDA.w $0820,Y
|80A363| STA.w $1AD2,X

|80A366| INX
|80A367| CPX.b #$0F
|80A369| BCC .next

|80A36B| PLP
|80A36C| RTS

UNREACH_80A36D:
|80A36D| db $EE,$EF,$F0,$F1,$F2,$FE,$FF,$00
|80A375| db $01,$02,$0E,$0F,$10,$11,$12

;===================================================================================================

ROUTINE_80A37C:
|80A37C| PHX
|80A37D| LDX.w $0630
|80A380| LDA.l UNREACH_80A38B,X
|80A384| STA.w $0630
|80A387| PLX
|80A388| ROL A
|80A389| ROR A
|80A38A| RTS

;===================================================================================================
; TODO more random?
;===================================================================================================
UNREACH_80A38B:
|80A38B| db $72,$5D,$87,$9C,$B1,$C6,$DB,$05
|80A393| db $1A,$D0,$21,$44,$59,$83,$6F,$98
|80A39B| db $D7,$EC,$AD,$C2,$01,$16,$2B,$F0
|80A3A3| db $55,$6A,$72,$BE,$94,$A9,$D3,$E8
|80A3AB| db $FD,$3C,$51,$12,$27,$66,$40,$90
|80A3B3| db $A5,$E4,$BA,$C3,$F9,$0D,$23,$38
|80A3BB| db $E0,$F5,$14,$34,$49,$5C,$73,$88
|80A3C3| db $4D,$77,$A1,$B6,$8C,$62,$7B,$0A
|80A3CB| db $9D,$B2,$C7,$06,$1B,$CB,$DC,$F1
|80A3D3| db $45,$5A,$65,$84,$99,$AB,$C3,$D8
|80A3DB| db $ED,$02,$2C,$80,$41,$30,$17,$56
|80A3E3| db $95,$AA,$B6,$D4,$E9,$FA,$13,$28
|80A3EB| db $3D,$91,$52,$67,$6B,$D0,$E5,$7C
|80A3F3| db $BB,$FA,$24,$07,$49,$39,$63,$78
|80A3FB| db $A2,$B7,$8D,$CC,$A6,$F6,$20,$4A
|80A403| db $58,$0B,$35,$89,$74,$98,$B3,$C8
|80A40B| db $DD,$F2,$07,$E1,$31,$46,$A9,$5B
|80A413| db $9A,$70,$85,$C4,$D9,$E7,$03,$18
|80A41B| db $2D,$57,$6C,$1C,$AB,$81,$96,$C0
|80A423| db $FA,$14,$D5,$EA,$29,$36,$53,$68
|80A42B| db $85,$A3,$B8,$92,$E6,$42,$7D,$3A
|80A433| db $4B,$A7,$BC,$FB,$D1,$25,$64,$79
|80A43B| db $E2,$0C,$F7,$CD,$21,$36,$4B,$60
|80A443| db $10,$8A,$9C,$C9,$D4,$B4,$F3,$08
|80A44B| db $47,$86,$9B,$75,$ED,$C5,$DA,$23
|80A453| db $43,$58,$04,$1D,$5C,$71,$32,$19
|80A45B| db $6D,$82,$C1,$D6,$97,$AC,$15,$B0
|80A463| db $00,$2A,$3E,$69,$72,$A8,$54,$93
|80A46B| db $BD,$D2,$E7,$26,$11,$3B,$FC,$EB
|80A473| db $65,$50,$7A,$8F,$B9,$A4,$C1,$E3
|80A47B| db $22,$0D,$37,$4C,$8B,$B5,$61,$76
|80A483| db $A0,$CA,$F8,$F4,$09,$10,$33,$48

;===================================================================================================

ROUTINE_80A48B:
|80A48B| SEP #$30
|80A48D| LDA.w $7E1471
|80A490| STA.w $7E1411
|80A493| LDA.w $7E1475
|80A496| STA.w $7E1415
|80A499| JSR ROUTINE_80CCBD
|80A49C| JSR ROUTINE_80CC93
|80A49F| BCC CODE_80A4A2

|80A4A1| RTS

CODE_80A4A2:
|80A4A2| LDA.w $7E27DB
|80A4A5| STA.w $7E1BB3

|80A4A8| LDA.w $7E27DB
|80A4AB| ASL A
|80A4AC| TAX

|80A4AD| LDA.l PTR16_80A4BC+0,X
|80A4B1| STA.b $12
|80A4B3| LDA.l PTR16_80A4BC+1,X
|80A4B7| STA.b $13
|80A4B9| JMP.w ($0012)

PTR16_80A4BC:
|80A4BC| dw ROUTINE_80A4DE
|80A4BE| dw ROUTINE_80A514
|80A4C0| dw ROUTINE_80A728
|80A4C2| dw ROUTINE_80A794
|80A4C4| dw ROUTINE_80A7EE
|80A4C6| dw ROUTINE_80A81D
|80A4C8| dw ROUTINE_80AB5F
|80A4CA| dw ROUTINE_80ACCD
|80A4CC| dw ROUTINE_80AD39
|80A4CE| dw ROUTINE_80AD4E
|80A4D0| dw ROUTINE_80AD6F
|80A4D2| dw Nothing_80ADC5
|80A4D4| dw Nothing_80ADC6
|80A4D6| dw ROUTINE_80A59E
|80A4D8| dw ROUTINE_80A5A8
|80A4DA| dw ROUTINE_80A5AF
|80A4DC| dw ROUTINE_80A7DF

;===================================================================================================

ROUTINE_80A4DE:
|80A4DE| LDA.b #$00
|80A4E0| STA.w $7E27ED
|80A4E3| STA.w $7E27EE
|80A4E6| STA.w $7E27F3
|80A4E9| LDA.w $146D
|80A4EC| BEQ CODE_80A4EF

|80A4EE| RTS

CODE_80A4EF:
|80A4EF| LDA.b #$03
|80A4F1| STA.w $7E27DF
|80A4F4| INC.w $7E27DB
|80A4F7| LDY.w $7E1416
|80A4FA| LDA.w $7E0810,Y
|80A4FD| BEQ .exit

|80A4FF| CMP.b #$FF
|80A501| BEQ .exit

|80A503| LDA.b #$07
|80A505| STA.w $7E27DB
|80A508| LDA.b #$02
|80A50A| STA.w $7E27EE
|80A50D| LDA.b #$03
|80A50F| STA.w $7E27F3
|80A512| RTS

.exit
|80A513| RTS

;===================================================================================================

ROUTINE_80A514:
|80A514| JSR ROUTINE_80A552
|80A517| LDA.w $7E27F4
|80A51A| STA.w $7E2751
|80A51D| LDA.w $7E1416
|80A520| STA.w $7E2000
|80A523| LDX.b #$01
|80A525| LDA.w $7E147D
|80A528| BEQ CODE_80A52B

|80A52A| INX

CODE_80A52B:
|80A52B| STX.w $7E27DE
|80A52E| LDY.w $7E2000
|80A531| LDX.w $7E27EE
|80A534| LDA.l UNREACH_80A54E,X
|80A538| LDX.b #$00
|80A53A| AND.b #$02
|80A53C| BEQ CODE_80A540

|80A53E| LDX.b #$0A

CODE_80A540:
|80A540| STX.w $7E27E7
|80A543| LDA.b #$00
|80A545| STA.w $7E27ED
|80A548| LDA.b #$0D
|80A54A| STA.w $7E27DB
|80A54D| RTS

UNREACH_80A54E:
|80A54E| db $01,$02,$00,$03

;===================================================================================================

ROUTINE_80A552:
|80A552| LDX.b #$08
|80A554| LDY.b #$00

CODE_80A556:
|80A556| LDA.b #$FF
|80A558| STA.w $7E2361,Y
|80A55B| STA.w $7E2511,Y
|80A55E| STA.w $7E2591,Y
|80A561| STA.w $7E2611,Y
|80A564| LDA.b #$00
|80A566| STA.w $7E2690,X
|80A569| STA.w $7E26A0,X
|80A56C| STA.w $7E26B0,X
|80A56F| STA.w $7E2698,X
|80A572| STA.w $7E26A8,X
|80A575| STA.w $7E26B8,X
|80A578| STA.w $7E26C0,X
|80A57B| STA.w $7E26D0,X
|80A57E| STA.w $7E26E0,X
|80A581| STA.w $7E26C8,X
|80A584| STA.w $7E26D8,X
|80A587| STA.w $7E26E8,X
|80A58A| TYA
|80A58B| CLC
|80A58C| ADC.b #$10
|80A58E| TAY
|80A58F| DEX
|80A590| BNE CODE_80A556

|80A592| LDA.b #$FF
|80A594| STA.w $7E2775
|80A597| STA.w $7E2797
|80A59A| STA.w $7E27B9
|80A59D| RTS

;===================================================================================================

ROUTINE_80A59E:
|80A59E| JSR ROUTINE_80BD2E
|80A5A1| JSR ROUTINE_80C39C
|80A5A4| INC.w $7E27DB
|80A5A7| RTS

;===================================================================================================

ROUTINE_80A5A8:
|80A5A8| JSR ROUTINE_80C500

|80A5AB| INC.w $7E27DB

|80A5AE| RTS

;===================================================================================================

ROUTINE_80A5AF:
|80A5AF| LDA.w $7E2331
|80A5B2| CLC
|80A5B3| ADC.w $7E2332
|80A5B6| ADC.w $7E2333
|80A5B9| ADC.w $7E2334
|80A5BC| ADC.w $7E2335
|80A5BF| ADC.w $7E2336
|80A5C2| ADC.w $7E2337
|80A5C5| ADC.w $7E2338
|80A5C8| STA.w $7E27E0

|80A5CB| LDA.w $7E2339
|80A5CE| CLC
|80A5CF| ADC.w $7E233A
|80A5D2| ADC.w $7E233B
|80A5D5| ADC.w $7E233C
|80A5D8| ADC.w $7E233D
|80A5DB| ADC.w $7E233E
|80A5DE| ADC.w $7E233F
|80A5E1| ADC.w $7E2340
|80A5E4| STA.w $7E27E1
|80A5E7| LDA.w $7E2341
|80A5EA| CLC
|80A5EB| ADC.w $7E2342
|80A5EE| ADC.w $7E2343
|80A5F1| ADC.w $7E2344
|80A5F4| ADC.w $7E2345
|80A5F7| ADC.w $7E2346
|80A5FA| ADC.w $7E2347
|80A5FD| ADC.w $7E2348
|80A600| STA.w $7E27E2

|80A603| LDA.w $7E2349
|80A606| CLC
|80A607| ADC.w $7E234A
|80A60A| ADC.w $7E234B
|80A60D| ADC.w $7E234C
|80A610| ADC.w $7E234D
|80A613| ADC.w $7E234E
|80A616| ADC.w $7E234F
|80A619| ADC.w $7E2350
|80A61C| STA.w $7E27E3

|80A61F| LDA.w $7E2351
|80A622| CLC
|80A623| ADC.w $7E2352
|80A626| ADC.w $7E2353
|80A629| ADC.w $7E2354
|80A62C| ADC.w $7E2355
|80A62F| ADC.w $7E2356
|80A632| ADC.w $7E2357
|80A635| ADC.w $7E2358
|80A638| STA.w $7E27E4
|80A63B| LDA.w $7E2359
|80A63E| CLC
|80A63F| ADC.w $7E235A
|80A642| ADC.w $7E235B
|80A645| ADC.w $7E235C
|80A648| ADC.w $7E235D
|80A64B| ADC.w $7E235E
|80A64E| ADC.w $7E235F
|80A651| ADC.w $7E2360
|80A654| STA.w $7E27E5

|80A657| JSR ROUTINE_80BEAC

|80A65A| LDA.w $7E2331
|80A65D| CLC
|80A65E| ADC.w $7E2332
|80A661| ADC.w $7E2333
|80A664| ADC.w $7E2334
|80A667| ADC.w $7E2335
|80A66A| ADC.w $7E2336
|80A66D| ADC.w $7E2337
|80A670| ADC.w $7E2338
|80A673| ADC.w $7E27E0
|80A676| STA.w $7E27E0
|80A679| LDA.w $7E2339
|80A67C| CLC
|80A67D| ADC.w $7E233A
|80A680| ADC.w $7E233B
|80A683| ADC.w $7E233C
|80A686| ADC.w $7E233D
|80A689| ADC.w $7E233E
|80A68C| ADC.w $7E233F
|80A68F| ADC.w $7E2340
|80A692| ADC.w $7E27E1
|80A695| STA.w $7E27E1
|80A698| LDA.w $7E2341
|80A69B| CLC
|80A69C| ADC.w $7E2342
|80A69F| ADC.w $7E2343
|80A6A2| ADC.w $7E2344
|80A6A5| ADC.w $7E2345
|80A6A8| ADC.w $7E2346
|80A6AB| ADC.w $7E2347
|80A6AE| ADC.w $7E2348
|80A6B1| ADC.w $7E27E2
|80A6B4| STA.w $7E27E2
|80A6B7| LDA.w $7E2349
|80A6BA| CLC
|80A6BB| ADC.w $7E234A
|80A6BE| ADC.w $7E234B
|80A6C1| ADC.w $7E234C
|80A6C4| ADC.w $7E234D
|80A6C7| ADC.w $7E234E
|80A6CA| ADC.w $7E234F
|80A6CD| ADC.w $7E2350
|80A6D0| ADC.w $7E27E3
|80A6D3| STA.w $7E27E3
|80A6D6| LDA.w $7E2351
|80A6D9| CLC
|80A6DA| ADC.w $7E2352
|80A6DD| ADC.w $7E2353
|80A6E0| ADC.w $7E2354
|80A6E3| ADC.w $7E2355
|80A6E6| ADC.w $7E2356
|80A6E9| ADC.w $7E2357
|80A6EC| ADC.w $7E2358
|80A6EF| ADC.w $7E27E4
|80A6F2| STA.w $7E27E4
|80A6F5| LDA.w $7E2359
|80A6F8| CLC
|80A6F9| ADC.w $7E235A
|80A6FC| ADC.w $7E235B
|80A6FF| ADC.w $7E235C
|80A702| ADC.w $7E235D
|80A705| ADC.w $7E235E
|80A708| ADC.w $7E235F
|80A70B| ADC.w $7E2360
|80A70E| ADC.w $7E27E5
|80A711| STA.w $7E27E5
|80A714| LDX.w $7E27ED
|80A717| BNE CODE_80A71F

|80A719| LDA.b #$02
|80A71B| STA.w $7E27DB
|80A71E| RTS

CODE_80A71F:
|80A71F| JSR ROUTINE_80B574
|80A722| LDA.b #$03
|80A724| STA.w $7E27DB
|80A727| RTS

;===================================================================================================

ROUTINE_80A728:
|80A728| JSR ROUTINE_80ADC7
|80A72B| BCS CODE_80A72E

|80A72D| RTS

CODE_80A72E:
|80A72E| LDA.w $7E27F0
|80A731| BEQ CODE_80A737

|80A733| JSR ROUTINE_80A764
|80A736| RTS

CODE_80A737:
|80A737| LDX.w $7E27F4
|80A73A| DEX
|80A73B| TXA
|80A73C| ASL A
|80A73D| ASL A
|80A73E| ASL A
|80A73F| ASL A
|80A740| TAX
|80A741| LDA.w $7E2361,X
|80A744| CMP.b #$FF
|80A746| BNE CODE_80A754

|80A748| JSR ROUTINE_80AB0E
|80A74B| BCC CODE_80A74E

|80A74D| RTS

CODE_80A74E:
|80A74E| LDA.b #$00
|80A750| STA.w $7E27DB
|80A753| RTS

CODE_80A754:
|80A754| INC.w $7E27DB
|80A757| LDA.b #$00
|80A759| STA.w $7E27ED
|80A75C| LDX.w $7E27F4
|80A75F| DEX
|80A760| STX.w $7E2751
|80A763| RTS

;===================================================================================================

ROUTINE_80A764:
|80A764| LDA.w $7E2751
|80A767| ASL A
|80A768| ASL A
|80A769| ASL A
|80A76A| ASL A
|80A76B| TAY
|80A76C| LDX.b #$00

CODE_80A76E:
|80A76E| LDA.w $7E2361,Y
|80A771| STA.w $7E2753,X
|80A774| CMP.b #$FF
|80A776| BEQ CODE_80A77C

|80A778| INX
|80A779| INY
|80A77A| BRA CODE_80A76E

CODE_80A77C:
|80A77C| LDA.b #$30
|80A77E| STA.w $7E2753,X
|80A781| LDA.b #$FF
|80A783| STA.w $7E2754,X
|80A786| STA.w $7E27DD
|80A789| LDA.b #$00
|80A78B| STA.w $7E27DC
|80A78E| LDA.b #$06
|80A790| STA.w $7E27DB
|80A793| RTS

;===================================================================================================

ROUTINE_80A794:
|80A794| LDX.b #$10
|80A796| LDY.b #$00

CODE_80A798:
|80A798| LDA.b #$FF
|80A79A| STA.w $7E23F1,Y
|80A79D| LDA.b #$00
|80A79F| STA.w $7E26F0,X
|80A7A2| STA.w $7E2700,X
|80A7A5| STA.w $7E2710,X
|80A7A8| STA.w $7E2720,X
|80A7AB| STA.w $7E2730,X
|80A7AE| STA.w $7E2740,X
|80A7B1| TYA
|80A7B2| CLC
|80A7B3| ADC.b #$10
|80A7B5| TAY
|80A7B6| DEX
|80A7B7| BNE CODE_80A798

|80A7B9| LDA.w $7E27F5
|80A7BC| STA.w $7E2752
|80A7BF| INC.w $7E27DB
|80A7C2| LDX.w $7E27EE
|80A7C5| LDA.l UNREACH_80A54E,X
|80A7C9| LDX.b #$00
|80A7CB| AND.b #$01
|80A7CD| BEQ CODE_80A7D1

|80A7CF| LDX.b #$09

CODE_80A7D1:
|80A7D1| STX.w $7E27E8
|80A7D4| LDA.b #$10
|80A7D6| STA.w $7E27DB
|80A7D9| LDA.b #$03
|80A7DB| STA.w $7E27F2
|80A7DE| RTS

;===================================================================================================

ROUTINE_80A7DF:
|80A7DF| LDA.w $7E27F2
|80A7E2| BEQ CODE_80A7E8

|80A7E4| DEC.w $7E27F2
|80A7E7| RTS

CODE_80A7E8:
|80A7E8| LDA.b #$04
|80A7EA| STA.w $7E27DB
|80A7ED| RTS

;===================================================================================================

ROUTINE_80A7EE:
|80A7EE| JSR ROUTINE_80B116
|80A7F1| BCS CODE_80A7F4

|80A7F3| RTS

CODE_80A7F4:
|80A7F4| DEC.w $7E2751
|80A7F7| BMI CODE_80A80E

|80A7F9| LDA.w $7E2751
|80A7FC| ASL A
|80A7FD| ASL A
|80A7FE| ASL A
|80A7FF| ASL A
|80A800| TAX
|80A801| LDA.w $7E2361,X
|80A804| CMP.b #$FF
|80A806| BEQ CODE_80A80E

|80A808| LDA.b #$03
|80A80A| STA.w $7E27DB
|80A80D| RTS

CODE_80A80E:
|80A80E| LDA.w $7E27ED
|80A811| BNE CODE_80A819

|80A813| JSR ROUTINE_80AB0E
|80A816| BCC CODE_80A819

|80A818| RTS

CODE_80A819:
|80A819| INC.w $7E27DB
|80A81C| RTS

;===================================================================================================

ROUTINE_80A81D:
|80A81D| LDX.w $1BB4
|80A820| LDA.w $7E2751
|80A823| STA.w $7E3B00,X
|80A826| LDA.w $7E2752
|80A829| STA.w $7E3B01,X
|80A82C| INC.w $1BB4
|80A82F| LDA.b #$01
|80A831| STA.w $7E27E9
|80A834| LDA.b #$00
|80A836| STA.w $7E2795
|80A839| STA.w $7E2796
|80A83C| LDX.w $7E27F4
|80A83F| DEX
|80A840| STX.w $7E2751

CODE_80A843:
|80A843| LDA.w $7E2751
|80A846| ASL A
|80A847| ASL A
|80A848| ASL A
|80A849| ASL A
|80A84A| TAX
|80A84B| LDA.w $7E2361,X
|80A84E| CMP.b #$FF
|80A850| BEQ CODE_80A8BB

|80A852| LDX.w $7E2751
|80A855| LDA.w $7E26C1,X
|80A858| CLC
|80A859| ADC.w $7E2691,X
|80A85C| STA.w $7E2001
|80A85F| CMP.w $7E2795
|80A862| BNE CODE_80A879

|80A864| LDA.w $7E26C9,X
|80A867| CLC
|80A868| ADC.w $7E2699,X
|80A86B| CMP.w $7E2796
|80A86E| BEQ CODE_80A872

|80A870| BCC CODE_80A87D

CODE_80A872:
|80A872| DEC.w $7E2751
|80A875| BMI CODE_80A8BB

|80A877| BRA CODE_80A843

CODE_80A879:
|80A879| BCS CODE_80A87D

|80A87B| BCC CODE_80A872

CODE_80A87D:
|80A87D| LDA.w $7E2001
|80A880| STA.w $7E2795
|80A883| LDA.w $7E26C9,X
|80A886| CLC
|80A887| ADC.w $7E2699,X
|80A88A| STA.w $7E2796
|80A88D| LDA.w $7E2751
|80A890| ASL A
|80A891| ASL A
|80A892| ASL A
|80A893| ASL A
|80A894| TAX
|80A895| LDY.b #$00

CODE_80A897:
|80A897| LDA.w $7E2361,X
|80A89A| STA.w $7E2775,Y
|80A89D| CMP.b #$FF
|80A89F| BEQ CODE_80A8A5

|80A8A1| INX
|80A8A2| INY
|80A8A3| BRA CODE_80A897

CODE_80A8A5:
|80A8A5| LDA.w $7E2751
|80A8A8| ASL A
|80A8A9| ASL A
|80A8AA| ASL A
|80A8AB| ASL A
|80A8AC| TAX

CODE_80A8AD:
|80A8AD| LDA.w $7E2511,X
|80A8B0| STA.w $7E2775,Y
|80A8B3| CMP.b #$FF
|80A8B5| BEQ CODE_80A872

|80A8B7| INX
|80A8B8| INY
|80A8B9| BRA CODE_80A8AD

CODE_80A8BB:
|80A8BB| LDA.w $7E2795
|80A8BE| SEC
|80A8BF| SBC.w $7E27E0
|80A8C2| BEQ CODE_80A8C9

|80A8C4| BMI CODE_80A8C9

|80A8C6| JMP.w CODE_80AA8D

CODE_80A8C9:
|80A8C9| INC.w $7E27E9
|80A8CC| LDA.b #$00
|80A8CE| STA.w $7E27B7
|80A8D1| STA.w $7E27B8
|80A8D4| LDX.w $7E27F4
|80A8D7| DEX
|80A8D8| STX.w $7E2751

CODE_80A8DB:
|80A8DB| LDA.w $7E2751
|80A8DE| ASL A
|80A8DF| ASL A
|80A8E0| ASL A
|80A8E1| ASL A
|80A8E2| TAX
|80A8E3| LDA.w $7E2361,X
|80A8E6| CMP.b #$FF
|80A8E8| BEQ CODE_80A953

|80A8EA| LDX.w $7E2751
|80A8ED| LDA.w $7E26D1,X
|80A8F0| CLC
|80A8F1| ADC.w $7E26A1,X
|80A8F4| STA.w $7E2001
|80A8F7| CMP.w $7E27B7
|80A8FA| BNE CODE_80A911

|80A8FC| LDA.w $7E26D9,X
|80A8FF| CLC
|80A900| ADC.w $7E26A9,X
|80A903| CMP.w $7E27B8
|80A906| BEQ CODE_80A90A

|80A908| BCC CODE_80A915

CODE_80A90A:
|80A90A| DEC.w $7E2751
|80A90D| BMI CODE_80A953

|80A90F| BRA CODE_80A8DB

CODE_80A911:
|80A911| BCS CODE_80A915

|80A913| BCC CODE_80A90A

CODE_80A915:
|80A915| LDA.w $7E2001
|80A918| STA.w $7E27B7
|80A91B| LDA.w $7E26D9,X
|80A91E| CLC
|80A91F| ADC.w $7E26A9,X
|80A922| STA.w $7E27B8
|80A925| LDA.w $7E2751
|80A928| ASL A
|80A929| ASL A
|80A92A| ASL A
|80A92B| ASL A
|80A92C| TAX
|80A92D| LDY.b #$00

CODE_80A92F:
|80A92F| LDA.w $7E2361,X
|80A932| STA.w $7E2797,Y
|80A935| CMP.b #$FF
|80A937| BEQ CODE_80A93D

|80A939| INX
|80A93A| INY
|80A93B| BRA CODE_80A92F

CODE_80A93D:
|80A93D| LDA.w $7E2751
|80A940| ASL A
|80A941| ASL A
|80A942| ASL A
|80A943| ASL A
|80A944| TAX

CODE_80A945:
|80A945| LDA.w $7E2591,X
|80A948| STA.w $7E2797,Y
|80A94B| CMP.b #$FF
|80A94D| BEQ CODE_80A90A

|80A94F| INX
|80A950| INY
|80A951| BRA CODE_80A945

CODE_80A953:
|80A953| LDA.w $7E27B7
|80A956| SEC
|80A957| SBC.w $7E27E2
|80A95A| BEQ CODE_80A961

|80A95C| BMI CODE_80A961

|80A95E| JMP.w CODE_80AA8D

CODE_80A961:
|80A961| INC.w $7E27E9
|80A964| LDA.b #$00
|80A966| STA.w $7E27D9
|80A969| STA.w $7E27DA
|80A96C| LDX.w $7E27F4
|80A96F| DEX
|80A970| STX.w $7E2751

CODE_80A973:
|80A973| LDA.w $7E2751
|80A976| ASL A
|80A977| ASL A
|80A978| ASL A
|80A979| ASL A
|80A97A| TAX
|80A97B| LDA.w $7E2361,X
|80A97E| CMP.b #$FF
|80A980| BEQ CODE_80A9EB

|80A982| LDX.w $7E2751
|80A985| LDA.w $7E26E1,X
|80A988| CLC
|80A989| ADC.w $7E26B1,X
|80A98C| STA.w $7E2001
|80A98F| CMP.w $7E27D9
|80A992| BNE CODE_80A9A9

|80A994| LDA.w $7E26E9,X
|80A997| CLC
|80A998| ADC.w $7E26B9,X
|80A99B| CMP.w $7E27DA
|80A99E| BEQ CODE_80A9A2

|80A9A0| BCC CODE_80A9AD

CODE_80A9A2:
|80A9A2| DEC.w $7E2751
|80A9A5| BMI CODE_80A9EB

|80A9A7| BRA CODE_80A973

CODE_80A9A9:
|80A9A9| BCS CODE_80A9AD

|80A9AB| BCC CODE_80A9A2

CODE_80A9AD:
|80A9AD| LDA.w $7E2001
|80A9B0| STA.w $7E27D9
|80A9B3| LDA.w $7E26E9,X
|80A9B6| CLC
|80A9B7| ADC.w $7E26B9,X
|80A9BA| STA.w $7E27DA
|80A9BD| LDA.w $7E2751
|80A9C0| ASL A
|80A9C1| ASL A
|80A9C2| ASL A
|80A9C3| ASL A
|80A9C4| TAX
|80A9C5| LDY.b #$00

CODE_80A9C7:
|80A9C7| LDA.w $7E2361,X
|80A9CA| STA.w $7E27B9,Y
|80A9CD| CMP.b #$FF
|80A9CF| BEQ CODE_80A9D5

|80A9D1| INX
|80A9D2| INY
|80A9D3| BRA CODE_80A9C7

CODE_80A9D5:
|80A9D5| LDA.w $7E2751
|80A9D8| ASL A
|80A9D9| ASL A
|80A9DA| ASL A
|80A9DB| ASL A
|80A9DC| TAX

CODE_80A9DD:
|80A9DD| LDA.w $7E2611,X
|80A9E0| STA.w $7E27B9,Y
|80A9E3| CMP.b #$FF
|80A9E5| BEQ CODE_80A9A2

|80A9E7| INX
|80A9E8| INY
|80A9E9| BRA CODE_80A9DD

CODE_80A9EB:
|80A9EB| LDA.w $7E27D9
|80A9EE| SEC
|80A9EF| SBC.w $7E27E4
|80A9F2| BEQ CODE_80A9F9

|80A9F4| BMI CODE_80A9F9

|80A9F6| JMP.w CODE_80AA8D

CODE_80A9F9:
|80A9F9| LDA.b #$00
|80A9FB| STA.w $7E27E9
|80A9FE| LDA.b #$0C
|80AA00| STA.w $7E27DB
|80AA03| LDA.w $7E27EE
|80AA06| BNE CODE_80AA0F

|80AA08| LDA.w $7E27F3
|80AA0B| ORA.b #$01
|80AA0D| BRA CODE_80AA2E

CODE_80AA0F:
|80AA0F| CMP.b #$01
|80AA11| BNE CODE_80AA1A

|80AA13| LDA.w $7E27F3
|80AA16| ORA.b #$02
|80AA18| BRA CODE_80AA2E

CODE_80AA1A:
|80AA1A| CMP.b #$02
|80AA1C| BNE CODE_80AA25

|80AA1E| LDA.w $7E27F3
|80AA21| ORA.b #$04
|80AA23| BRA CODE_80AA2E

CODE_80AA25:
|80AA25| CMP.b #$03
|80AA27| BNE CODE_80AA65

|80AA29| LDA.w $7E27F3
|80AA2C| ORA.b #$08

CODE_80AA2E:
|80AA2E| STA.w $7E27F3
|80AA31| AND.b #$0F
|80AA33| CMP.b #$0F
|80AA35| BEQ CODE_80AA65

|80AA37| LDA.b #$20
|80AA39| STA.w $7E27EA
|80AA3C| INC.w $7E27EE
|80AA3F| LDA.w $7E27ED
|80AA42| BNE CODE_80AA57

|80AA44| LDA.b #$01
|80AA46| STA.w $7E27DB
|80AA49| LDY.w $1416
|80AA4C| LDA.w $0810,Y
|80AA4F| BEQ CODE_80AA56

CODE_80AA51:
|80AA51| LDA.b #$00
|80AA53| STA.w $7E27DB

CODE_80AA56:
|80AA56| RTS

CODE_80AA57:
|80AA57| LDA.b #$07
|80AA59| STA.w $7E27DB
|80AA5C| LDY.w $1416
|80AA5F| LDA.w $0810,Y
|80AA62| BEQ CODE_80AA51

|80AA64| RTS

CODE_80AA65:
|80AA65| LDA.b #$00
|80AA67| STA.w $7E27EE
|80AA6A| STA.w $7E27F3
|80AA6D| STA.w $7E27ED
|80AA70| LDY.w $1416
|80AA73| LDA.w $0810,Y
|80AA76| BEQ CODE_80AA82

|80AA78| CMP.b #$FF
|80AA7A| BEQ CODE_80AA82

|80AA7C| LDA.b #$08
|80AA7E| STA.w $7E27DB
|80AA81| RTS

CODE_80AA82:
|80AA82| JSR ROUTINE_80AB0E
|80AA85| BCS CODE_80AA8C

|80AA87| LDA.b #$40
|80AA89| STA.w $7E27EA

CODE_80AA8C:
|80AA8C| RTS

CODE_80AA8D:
|80AA8D| JSR ROUTINE_80AAA6
|80AA90| BCC CODE_80AA95

|80AA92| JMP.w CODE_80A9F9

CODE_80AA95:
|80AA95| LDA.b #$00
|80AA97| STA.w $7E27DC
|80AA9A| STA.w $7E27EC
|80AA9D| LDA.b #$FF
|80AA9F| STA.w $7E27DD
|80AAA2| INC.w $7E27DB
|80AAA5| RTS

;===================================================================================================

ROUTINE_80AAA6:
|80AAA6| LDA.w $7E27E9
|80AAA9| CMP.b #$03
|80AAAB| BEQ CODE_80AAF1

|80AAAD| CMP.b #$02
|80AAAF| BEQ CODE_80AAD4

|80AAB1| CMP.b #$01
|80AAB3| BEQ CODE_80AAB7

|80AAB5| SEC
|80AAB6| RTS

CODE_80AAB7:
|80AAB7| LDA.w $7E2795
|80AABA| STA.w $7E2773
|80AABD| LDA.w $7E2796
|80AAC0| STA.w $7E2774
|80AAC3| LDX.b #$00

CODE_80AAC5:
|80AAC5| LDA.w $7E2775,X
|80AAC8| STA.w $7E2753,X
|80AACB| CMP.b #$FF
|80AACD| BEQ CODE_80AAD2

|80AACF| INX
|80AAD0| BRA CODE_80AAC5

CODE_80AAD2:
|80AAD2| CLC
|80AAD3| RTS

CODE_80AAD4:
|80AAD4| LDA.w $7E27B7
|80AAD7| STA.w $7E2773
|80AADA| LDA.w $7E27B8
|80AADD| STA.w $7E2774
|80AAE0| LDX.b #$00

CODE_80AAE2:
|80AAE2| LDA.w $7E2797,X
|80AAE5| STA.w $7E2753,X
|80AAE8| CMP.b #$FF
|80AAEA| BEQ CODE_80AAEF

|80AAEC| INX
|80AAED| BRA CODE_80AAE2

CODE_80AAEF:
|80AAEF| CLC
|80AAF0| RTS

CODE_80AAF1:
|80AAF1| LDA.w $7E27D9
|80AAF4| STA.w $7E2773
|80AAF7| LDA.w $7E27DA
|80AAFA| STA.w $7E2774
|80AAFD| LDX.b #$00

CODE_80AAFF:
|80AAFF| LDA.w $7E27B9,X
|80AB02| STA.w $7E2753,X
|80AB05| CMP.b #$FF
|80AB07| BEQ CODE_80AB0C

|80AB09| INX
|80AB0A| BRA CODE_80AAFF

CODE_80AB0C:
|80AB0C| CLC
|80AB0D| RTS

;===================================================================================================

ROUTINE_80AB0E:
|80AB0E| LDY.w $1416
|80AB11| LDA.w $0810,Y
|80AB14| CMP.b #$FF
|80AB16| BNE CODE_80AB3C

|80AB18| LDA.w $0821,Y
|80AB1B| BEQ CODE_80AB26

|80AB1D| LDA.w $0822,Y
|80AB20| BNE CODE_80AB26

|80AB22| LDX.b #$B0
|80AB24| BNE CODE_80AB32

CODE_80AB26:
|80AB26| LDA.w $081F,Y
|80AB29| BEQ CODE_80AB5D

|80AB2B| LDA.w $081E,Y
|80AB2E| BNE CODE_80AB5D

|80AB30| LDX.b #$A0

CODE_80AB32:
|80AB32| STX.w $7E27EB
|80AB35| LDA.b #$0A
|80AB37| STA.w $7E27DB
|80AB3A| SEC
|80AB3B| RTS

CODE_80AB3C:
|80AB3C| CMP.b #$00
|80AB3E| BEQ CODE_80AB5D

|80AB40| LDA.w $7E27ED
|80AB43| BEQ CODE_80AB4C

|80AB45| LDA.b #$08
|80AB47| STA.w $7E27DB
|80AB4A| SEC
|80AB4B| RTS

CODE_80AB4C:
|80AB4C| LDA.b #$07
|80AB4E| STA.w $7E27DB
|80AB51| LDA.b #$02
|80AB53| STA.w $7E27EE
|80AB56| LDA.b #$03
|80AB58| STA.w $7E27F3
|80AB5B| SEC
|80AB5C| RTS

CODE_80AB5D:
|80AB5D| CLC
|80AB5E| RTS

;===================================================================================================

ROUTINE_80AB5F:
|80AB5F| JSR ROUTINE_80ACA8
|80AB62| BCC CODE_80AB65

|80AB64| RTS

CODE_80AB65:
|80AB65| LDA.w $146D
|80AB68| BEQ CODE_80AB77

|80AB6A| CMP.b #$11
|80AB6C| BEQ CODE_80AB77

|80AB6E| CMP.b #$04
|80AB70| BEQ CODE_80AB77

|80AB72| CMP.b #$0B
|80AB74| BEQ CODE_80AB77

|80AB76| RTS

CODE_80AB77:
|80AB77| LDA.w $1AC0
|80AB7A| AND.b #$82
|80AB7C| BEQ CODE_80AB7F

|80AB7E| RTS

CODE_80AB7F:
|80AB7F| LDX.w $7E27DC
|80AB82| LDA.w $7E2753,X
|80AB85| CMP.b #$FF
|80AB87| BNE CODE_80AB9D

|80AB89| LDA.b #$0B
|80AB8B| STA.w $7E27DB
|80AB8E| LDA.b #$00
|80AB90| STA.w $7E27E9
|80AB93| STA.w $7E27EE
|80AB96| STA.w $7E27F3
|80AB99| STA.w $7E27ED
|80AB9C| RTS

CODE_80AB9D:
|80AB9D| INC.w $7E27DC
|80ABA0| AND.b #$03
|80ABA2| BEQ CODE_80ABBA

|80ABA4| LDA.w $146D
|80ABA7| CMP.b #$11
|80ABA9| BEQ CODE_80ABE5

|80ABAB| LDA.b #$00
|80ABAD| STA.b $AF
|80ABAF| LDA.w $7E2753,X
|80ABB2| AND.b #$03
|80ABB4| STA.b $B0
|80ABB6| STA.w $7E27F1
|80ABB9| RTS

CODE_80ABBA:
|80ABBA| LDA.w $7E2753,X
|80ABBD| CMP.b #$10
|80ABBF| BNE CODE_80ABE9

|80ABC1| LDA.w $146D
|80ABC4| CMP.b #$11
|80ABC6| BNE CODE_80ABD7

|80ABC8| LDA.w $7E27F1
|80ABCB| AND.b #$03
|80ABCD| BEQ CODE_80ABD7

|80ABCF| LDY.w $1416
|80ABD2| LDA.w $0810,Y
|80ABD5| BEQ CODE_80ABE5

CODE_80ABD7:
|80ABD7| LDA.b #$80
|80ABD9| STA.b $AF
|80ABDB| LDA.b #$00
|80ABDD| STA.b $B0
|80ABDF| LDA.b #$10
|80ABE1| STA.w $7E27F1
|80ABE4| RTS

CODE_80ABE5:
|80ABE5| DEC.w $7E27DC
|80ABE8| RTS

CODE_80ABE9:
|80ABE9| LDA.w $7E2753,X
|80ABEC| CMP.b #$20
|80ABEE| BNE CODE_80AC14

|80ABF0| LDA.w $146D
|80ABF3| CMP.b #$11
|80ABF5| BNE CODE_80AC06

|80ABF7| LDA.w $7E27F1
|80ABFA| AND.b #$03
|80ABFC| BEQ CODE_80ABD7

|80ABFE| LDY.w $1416
|80AC01| LDA.w $0810,Y
|80AC04| BEQ CODE_80ABE5

CODE_80AC06:
|80AC06| LDA.b #$00
|80AC08| STA.b $AF
|80AC0A| LDA.b #$80
|80AC0C| STA.b $B0
|80AC0E| LDA.b #$20
|80AC10| STA.w $7E27F1
|80AC13| RTS

CODE_80AC14:
|80AC14| LDA.w $146D
|80AC17| CMP.b #$11
|80AC19| BEQ CODE_80ABE5

|80AC1B| LDA.w $7E2753,X
|80AC1E| CMP.b #$30
|80AC20| BNE CODE_80AC2E

|80AC22| STA.w $7E27F1
|80AC25| LDA.b #$40
|80AC27| STA.b $AF
|80AC29| LDA.b #$00
|80AC2B| STA.b $B0
|80AC2D| RTS

CODE_80AC2E:
|80AC2E| LDA.w $7E2753,X
|80AC31| CMP.b #$40
|80AC33| BNE CODE_80AC3F

|80AC35| STA.w $7E27F1
|80AC38| LDA.b #$8B
|80AC3A| STA.w $7E27EC
|80AC3D| BRA ROUTINE_80ACA8

CODE_80AC3F:
|80AC3F| LDA.w $7E2753,X
|80AC42| CMP.b #$50
|80AC44| BNE CODE_80AC50

|80AC46| STA.w $7E27F1
|80AC49| LDA.b #$0B
|80AC4B| STA.w $7E27EC
|80AC4E| BRA ROUTINE_80ACA8

CODE_80AC50:
|80AC50| LDA.w $7E2753,X
|80AC53| CMP.b #$60
|80AC55| BNE CODE_80AC61

|80AC57| STA.w $7E27F1
|80AC5A| LDA.b #$8B
|80AC5C| STA.w $7E27EC
|80AC5F| BRA ROUTINE_80ACA8

CODE_80AC61:
|80AC61| LDA.w $7E2753,X
|80AC64| CMP.b #$70
|80AC66| BNE CODE_80AC72

|80AC68| STA.w $7E27F1
|80AC6B| LDA.b #$0B
|80AC6D| STA.w $7E27EC
|80AC70| BRA ROUTINE_80ACA8

CODE_80AC72:
|80AC72| LDA.w $7E2753,X
|80AC75| CMP.b #$80
|80AC77| BNE CODE_80AC83

|80AC79| STA.w $7E27F1
|80AC7C| LDA.b #$87
|80AC7E| STA.w $7E27EC
|80AC81| BRA ROUTINE_80ACA8

CODE_80AC83:
|80AC83| LDA.w $7E2753,X
|80AC86| CMP.b #$90
|80AC88| BNE CODE_80AC94

|80AC8A| STA.w $7E27F1
|80AC8D| LDA.b #$07
|80AC8F| STA.w $7E27EC
|80AC92| BRA ROUTINE_80ACA8

CODE_80AC94:
|80AC94| LDA.w $7E2753,X
|80AC97| CMP.b #$A0
|80AC99| BEQ CODE_80AC9F

|80AC9B| CMP.b #$B0
|80AC9D| BNE CODE_80ACA7

CODE_80AC9F:
|80AC9F| STA.w $7E27F1
|80ACA2| LDA.b #$40
|80ACA4| STA.b $B0
|80ACA6| RTS

CODE_80ACA7:
|80ACA7| RTS

;===================================================================================================

ROUTINE_80ACA8:
|80ACA8| LDA.w $7E27EC
|80ACAB| AND.b #$7F
|80ACAD| BNE CODE_80ACB4

|80ACAF| STA.w $7E27EC
|80ACB2| CLC
|80ACB3| RTS

CODE_80ACB4:
|80ACB4| LDA.b #$FF
|80ACB6| STA.w $7E27DD
|80ACB9| DEC.w $7E27EC
|80ACBC| LDA.w $7E27EC
|80ACBF| BMI CODE_80ACC7

|80ACC1| LDA.b #$01
|80ACC3| STA.b $A8
|80ACC5| SEC
|80ACC6| RTS

CODE_80ACC7:
|80ACC7| LDA.b #$02
|80ACC9| STA.b $A8
|80ACCB| SEC
|80ACCC| RTS

;===================================================================================================

ROUTINE_80ACCD:
|80ACCD| JSR ROUTINE_80A552
|80ACD0| LDA.w $1416
|80ACD3| LDX.w $7E27F4
|80ACD6| STA.w $7E23E0,X
|80ACD9| STA.w $7E2000
|80ACDC| JSR ROUTINE_80AD19
|80ACDF| BCC CODE_80ACE7

|80ACE1| LDA.b #$08
|80ACE3| STA.w $7E27DB
|80ACE6| RTS

CODE_80ACE7:
|80ACE7| LDA.b #$1F
|80ACE9| LDX.w $147D
|80ACEC| BEQ CODE_80ACF0

|80ACEE| LDA.b #$2F

CODE_80ACF0:
|80ACF0| LDX.w $7E27F4
|80ACF3| STA.w $7E23E8,X
|80ACF6| DEX
|80ACF7| TXA
|80ACF8| ASL A
|80ACF9| ASL A
|80ACFA| ASL A
|80ACFB| ASL A
|80ACFC| TAX
|80ACFD| LDA.b #$00
|80ACFF| STA.w $7E2361,X
|80AD02| LDA.b #$FF
|80AD04| STA.w $7E2362,X
|80AD07| LDA.b #$01
|80AD09| STA.w $7E27ED
|80AD0C| LDX.w $7E27F4
|80AD0F| DEX
|80AD10| STX.w $7E2751
|80AD13| LDA.b #$0D
|80AD15| STA.w $7E27DB
|80AD18| RTS

;===================================================================================================

ROUTINE_80AD19:
|80AD19| LDY.w $7E2000

.next
|80AD1C| LDA.w $0810,Y
|80AD1F| BEQ .fail

|80AD21| CMP.b #$FF
|80AD23| BEQ .fail

|80AD25| CMP.b #$01
|80AD27| BNE .not_this

|80AD29| LDA.b #$01
|80AD2B| STA.w $7E27F0
|80AD2E| SEC
|80AD2F| RTS

.not_this
|80AD30| TYA
|80AD31| SEC
|80AD32| SBC.b #$10
|80AD34| TAY
|80AD35| BRA .next

.fail
|80AD37| CLC
|80AD38| RTS

;===================================================================================================

ROUTINE_80AD39:
|80AD39| LDA.b #$00
|80AD3B| STA.w $7E27DC

|80AD3E| LDA.b #$30
|80AD40| STA.w $7E2753

|80AD43| LDA.b #$FF
|80AD45| STA.w $7E2754

|80AD48| LDA.b #$06
|80AD4A| STA.w $7E27DB

|80AD4D| RTS

;===================================================================================================

ROUTINE_80AD4E:
|80AD4E| LDA.b #$00
|80AD50| STA.w $7E27DC
|80AD53| LDX.b #$00
|80AD55| LDA.w $147D
|80AD58| BEQ CODE_80AD5C

|80AD5A| LDX.b #$01

CODE_80AD5C:
|80AD5C| STX.w $7E2753
|80AD5F| LDA.b #$01
|80AD61| STA.w $7E2754
|80AD64| LDA.b #$FF
|80AD66| STA.w $7E2755
|80AD69| LDA.b #$06
|80AD6B| STA.w $7E27DB
|80AD6E| RTS

;===================================================================================================

ROUTINE_80AD6F:
|80AD6F| LDA.b #$00
|80AD71| STA.w $7E27DC
|80AD74| LDA.w $7E27EB
|80AD77| BNE CODE_80AD7A

|80AD79| RTS

CODE_80AD7A:
|80AD7A| CMP.b #$B0
|80AD7C| BNE CODE_80AD9B

|80AD7E| LDX.b #$00
|80AD80| LDA.w $147D
|80AD83| BEQ CODE_80AD87

|80AD85| LDX.b #$01

CODE_80AD87:
|80AD87| STX.w $7E2753
|80AD8A| LDA.w $7E27EB
|80AD8D| STA.w $7E2754
|80AD90| LDA.b #$FF
|80AD92| STA.w $7E2755

CODE_80AD95:
|80AD95| LDA.b #$06
|80AD97| STA.w $7E27DB
|80AD9A| RTS

CODE_80AD9B:
|80AD9B| CMP.b #$A0
|80AD9D| BNE CODE_80ADB8

|80AD9F| LDX.b #$00
|80ADA1| LDA.w $147D
|80ADA4| BNE CODE_80ADA8

|80ADA6| LDX.b #$02

CODE_80ADA8:
|80ADA8| STX.w $7E2753
|80ADAB| LDA.w $7E27EB
|80ADAE| STA.w $7E2754
|80ADB1| LDA.b #$FF
|80ADB3| STA.w $7E2755
|80ADB6| BRA CODE_80AD95

CODE_80ADB8:
|80ADB8| LDA.w $7E27EB
|80ADBB| STA.w $7E2753
|80ADBE| LDA.b #$FF
|80ADC0| STA.w $7E2754
|80ADC3| BRA CODE_80AD95

;===================================================================================================

Nothing_80ADC5:
|80ADC5| RTS

;===================================================================================================

Nothing_80ADC6:
|80ADC6| RTS

;===================================================================================================

ROUTINE_80ADC7:
|80ADC7| LDA.b #$00
|80ADC9| STA.w $7E27E6
|80ADCC| LDA.w $7E27E7
|80ADCF| ASL A
|80ADD0| TAX
|80ADD1| LDA.l PTR16_80ADE0,X
|80ADD5| STA.b $12
|80ADD7| LDA.l PTR16_80ADE1,X
|80ADDB| STA.b $13
|80ADDD| JMP.w ($0012)

PTR16_80ADE0:
|80ADE0| dw ROUTINE_80AE10
|80ADE2| dw ROUTINE_80AE15
|80ADE4| dw ROUTINE_80AE36
|80ADE6| dw ROUTINE_80AE5D
|80ADE8| dw ROUTINE_80AE80
|80ADEA| dw ROUTINE_80AE8E
|80ADEC| dw ROUTINE_80AE98
|80ADEE| dw ROUTINE_80AEB9
|80ADF0| dw ROUTINE_80AEE0
|80ADF2| dw ROUTINE_80AF03
|80ADF4| dw ROUTINE_80AF13
|80ADF6| dw ROUTINE_80AF18
|80ADF8| dw ROUTINE_80AF39
|80ADFA| dw ROUTINE_80AF60
|80ADFC| dw ROUTINE_80AF83
|80ADFE| dw ROUTINE_80AF91
|80AE00| dw ROUTINE_80AF9B
|80AE02| dw ROUTINE_80AFBC
|80AE04| dw ROUTINE_80AFE3
|80AE06| dw ROUTINE_80B006
|80AE08| dw ROUTINE_80B016
|80AE0A| dw ROUTINE_80B056
|80AE0C| dw ROUTINE_80B096
|80AE0E| dw ROUTINE_80B0D6

;===================================================================================================

ROUTINE_80AE10:
|80AE10| LDA.b #$02
|80AE12| JSR ROUTINE_80B9CB

ROUTINE_80AE15:
|80AE15| LDA.b #$01
|80AE17| STA.w $7E27E7
|80AE1A| LDY.w $7E2000
|80AE1D| LDA.w $081F,Y
|80AE20| BEQ ROUTINE_80AE36

|80AE22| CMP.b #$FF
|80AE24| BEQ ROUTINE_80AE8E

|80AE26| JSR ROUTINE_80B311
|80AE29| BCC CODE_80AE2C

|80AE2B| RTS

CODE_80AE2C:
|80AE2C| LDA.b #$00
|80AE2E| STA.w $7E27EF
|80AE31| JSR ROUTINE_80B84B
|80AE34| BRA ROUTINE_80AE5D

;===================================================================================================

ROUTINE_80AE36:
|80AE36| LDA.b #$02
|80AE38| STA.w $7E27E7
|80AE3B| LDY.w $7E2000
|80AE3E| LDA.w $082F,Y
|80AE41| BEQ CODE_80AE4D

|80AE43| CMP.b #$FF
|80AE45| BEQ CODE_80AE4D

|80AE47| JSR ROUTINE_80B311
|80AE4A| BCC CODE_80AE4D

|80AE4C| RTS

CODE_80AE4D:
|80AE4D| JSR ROUTINE_80B894
|80AE50| LDA.w $7E27EF
|80AE53| BEQ ROUTINE_80AE15

|80AE55| LDA.b #$00
|80AE57| STA.w $7E27EF
|80AE5A| JMP.w ROUTINE_80B016

;===================================================================================================

ROUTINE_80AE5D:
|80AE5D| LDA.b #$03
|80AE5F| STA.w $7E27E7
|80AE62| LDY.w $7E2000
|80AE65| LDA.w $0810,Y
|80AE68| BNE ROUTINE_80AE8E

|80AE6A| JSR ROUTINE_80B7EF
|80AE6D| LDY.w $7E2000
|80AE70| LDA.w $081F,Y
|80AE73| BEQ CODE_80AE7B

|80AE75| CMP.b #$FF
|80AE77| BEQ ROUTINE_80AE8E

|80AE79| BNE ROUTINE_80AE80

CODE_80AE7B:
|80AE7B| JSR ROUTINE_80B793
|80AE7E| BRA ROUTINE_80AE15

;===================================================================================================

ROUTINE_80AE80:
|80AE80| LDA.b #$04
|80AE82| STA.w $7E27E7
|80AE85| LDY.w $7E2000
|80AE88| JSR ROUTINE_80B311
|80AE8B| BCC ROUTINE_80AE5D

|80AE8D| RTS

;===================================================================================================

ROUTINE_80AE8E:
|80AE8E| LDA.b #$05
|80AE90| STA.w $7E27E7
|80AE93| LDA.b #$01
|80AE95| JSR ROUTINE_80B9CB

ROUTINE_80AE98:
|80AE98| LDA.b #$06
|80AE9A| STA.w $7E27E7
|80AE9D| LDY.w $7E2000
|80AEA0| LDA.w $0821,Y
|80AEA3| BEQ ROUTINE_80AEB9

|80AEA5| CMP.b #$FF
|80AEA7| BEQ CODE_80AF11

|80AEA9| JSR ROUTINE_80B3E2
|80AEAC| BCC CODE_80AEAF

|80AEAE| RTS

CODE_80AEAF:
|80AEAF| LDA.b #$00
|80AEB1| STA.w $7E27EF
|80AEB4| JSR ROUTINE_80B866
|80AEB7| BRA ROUTINE_80AEE0

;===================================================================================================

ROUTINE_80AEB9:
|80AEB9| LDA.b #$07
|80AEBB| STA.w $7E27E7
|80AEBE| LDY.w $7E2000
|80AEC1| LDA.w $0831,Y
|80AEC4| BEQ CODE_80AED0

|80AEC6| CMP.b #$FF
|80AEC8| BEQ CODE_80AED0

|80AECA| JSR ROUTINE_80B3E2
|80AECD| BCC CODE_80AED0

|80AECF| RTS

CODE_80AED0:
|80AED0| JSR ROUTINE_80B939
|80AED3| LDA.w $7E27EF
|80AED6| BEQ ROUTINE_80AE98

|80AED8| LDA.b #$00
|80AEDA| STA.w $7E27EF
|80AEDD| JMP.w ROUTINE_80B056

;===================================================================================================

ROUTINE_80AEE0:
|80AEE0| LDA.b #$08
|80AEE2| STA.w $7E27E7
|80AEE5| LDY.w $7E2000
|80AEE8| LDA.w $0810,Y
|80AEEB| BNE CODE_80AF11

|80AEED| JSR ROUTINE_80B81D
|80AEF0| LDY.w $7E2000
|80AEF3| LDA.w $0821,Y
|80AEF6| BEQ CODE_80AEFE

|80AEF8| CMP.b #$FF
|80AEFA| BEQ CODE_80AF11

|80AEFC| BNE ROUTINE_80AF03

CODE_80AEFE:
|80AEFE| JSR ROUTINE_80B7C1
|80AF01| BRA ROUTINE_80AE98

;===================================================================================================

ROUTINE_80AF03:
|80AF03| LDA.b #$09
|80AF05| STA.w $7E27E7
|80AF08| LDY.w $7E2000
|80AF0B| JSR ROUTINE_80B3E2
|80AF0E| BCC ROUTINE_80AEE0

|80AF10| RTS

CODE_80AF11:
|80AF11| SEC
|80AF12| RTS

;===================================================================================================

ROUTINE_80AF13:
|80AF13| LDA.b #$01
|80AF15| JSR ROUTINE_80B9CB

ROUTINE_80AF18:
|80AF18| LDA.b #$0B
|80AF1A| STA.w $7E27E7
|80AF1D| LDY.w $7E2000
|80AF20| LDA.w $0821,Y
|80AF23| BEQ ROUTINE_80AF39

|80AF25| CMP.b #$FF
|80AF27| BEQ ROUTINE_80AF91

|80AF29| JSR ROUTINE_80B3E2
|80AF2C| BCC CODE_80AF2F

|80AF2E| RTS

CODE_80AF2F:
|80AF2F| LDA.b #$00
|80AF31| STA.w $7E27EF
|80AF34| JSR ROUTINE_80B866
|80AF37| BRA ROUTINE_80AF60

;===================================================================================================

ROUTINE_80AF39:
|80AF39| LDA.b #$0C
|80AF3B| STA.w $7E27E7
|80AF3E| LDY.w $7E2000
|80AF41| LDA.w $0831,Y
|80AF44| BEQ CODE_80AF50

|80AF46| CMP.b #$FF
|80AF48| BEQ CODE_80AF50

|80AF4A| JSR ROUTINE_80B3E2
|80AF4D| BCC CODE_80AF50

|80AF4F| RTS

CODE_80AF50:
|80AF50| JSR ROUTINE_80B939
|80AF53| LDA.w $7E27EF
|80AF56| BEQ ROUTINE_80AF18

|80AF58| LDA.b #$00
|80AF5A| STA.w $7E27EF
|80AF5D| JMP.w ROUTINE_80B096

;===================================================================================================

ROUTINE_80AF60:
|80AF60| LDA.b #$0D
|80AF62| STA.w $7E27E7
|80AF65| LDY.w $7E2000
|80AF68| LDA.w $0810,Y
|80AF6B| BNE ROUTINE_80AF91

|80AF6D| JSR ROUTINE_80B81D
|80AF70| LDY.w $7E2000
|80AF73| LDA.w $0821,Y
|80AF76| BEQ CODE_80AF7E

|80AF78| CMP.b #$FF
|80AF7A| BEQ ROUTINE_80AF91

|80AF7C| BNE ROUTINE_80AF83

CODE_80AF7E:
|80AF7E| JSR ROUTINE_80B7C1
|80AF81| BRA ROUTINE_80AF18

;===================================================================================================

ROUTINE_80AF83:
|80AF83| LDA.b #$0E
|80AF85| STA.w $7E27E7
|80AF88| LDY.w $7E2000
|80AF8B| JSR ROUTINE_80B3E2
|80AF8E| BCC ROUTINE_80AF60

|80AF90| RTS

;===================================================================================================

ROUTINE_80AF91:
|80AF91| LDA.b #$0F
|80AF93| STA.w $7E27E7
|80AF96| LDA.b #$02
|80AF98| JSR ROUTINE_80B9CB

ROUTINE_80AF9B:
|80AF9B| LDA.b #$10
|80AF9D| STA.w $7E27E7
|80AFA0| LDY.w $7E2000
|80AFA3| LDA.w $081F,Y
|80AFA6| BEQ ROUTINE_80AFBC

|80AFA8| CMP.b #$FF
|80AFAA| BEQ CODE_80B014

|80AFAC| JSR ROUTINE_80B311
|80AFAF| BCC CODE_80AFB2

|80AFB1| RTS

CODE_80AFB2:
|80AFB2| LDA.b #$00
|80AFB4| STA.w $7E27EF
|80AFB7| JSR ROUTINE_80B84B
|80AFBA| BRA ROUTINE_80AFE3

;===================================================================================================

ROUTINE_80AFBC:
|80AFBC| LDA.b #$11
|80AFBE| STA.w $7E27E7
|80AFC1| LDY.w $7E2000
|80AFC4| LDA.w $082F,Y
|80AFC7| BEQ CODE_80AFD3

|80AFC9| CMP.b #$FF
|80AFCB| BEQ CODE_80AFD3

|80AFCD| JSR ROUTINE_80B311
|80AFD0| BCC CODE_80AFD3

|80AFD2| RTS

CODE_80AFD3:
|80AFD3| JSR ROUTINE_80B894
|80AFD6| LDA.w $7E27EF
|80AFD9| BEQ ROUTINE_80AF9B

|80AFDB| LDA.b #$00
|80AFDD| STA.w $7E27EF
|80AFE0| JMP.w ROUTINE_80B0D6

;===================================================================================================

ROUTINE_80AFE3:
|80AFE3| LDA.b #$12
|80AFE5| STA.w $7E27E7
|80AFE8| LDY.w $7E2000
|80AFEB| LDA.w $0810,Y
|80AFEE| BNE CODE_80B014

|80AFF0| JSR ROUTINE_80B7EF
|80AFF3| LDY.w $7E2000
|80AFF6| LDA.w $081F,Y
|80AFF9| BEQ CODE_80B001

|80AFFB| CMP.b #$FF
|80AFFD| BEQ CODE_80B014

|80AFFF| BNE ROUTINE_80B006

CODE_80B001:
|80B001| JSR ROUTINE_80B793
|80B004| BRA ROUTINE_80AF9B

;===================================================================================================

ROUTINE_80B006:
|80B006| LDA.b #$13
|80B008| STA.w $7E27E7
|80B00B| LDY.w $7E2000
|80B00E| JSR ROUTINE_80B311
|80B011| BCC ROUTINE_80AFE3

|80B013| RTS

CODE_80B014:
|80B014| SEC
|80B015| RTS

;===================================================================================================

ROUTINE_80B016:
|80B016| LDA.b #$14
|80B018| STA.w $7E27E7
|80B01B| LDY.w $7E2000
|80B01E| LDA.w $7E2121,Y
|80B021| BEQ CODE_80B029

|80B023| CMP.b #$FF
|80B025| BEQ CODE_80B053

|80B027| BNE CODE_80B032

CODE_80B029:
|80B029| LDA.w $7E2131,Y
|80B02C| BEQ CODE_80B053

|80B02E| CMP.b #$FF
|80B030| BEQ CODE_80B053

CODE_80B032:
|80B032| LDX.w $7E2320
|80B035| LDA.b #$01
|80B037| STA.w $7E2321,X
|80B03A| LDA.b #$FF
|80B03C| STA.w $7E2322,X
|80B03F| INC.w $7E2320
|80B042| JSR ROUTINE_80B3E2
|80B045| BCC CODE_80B048

|80B047| RTS

CODE_80B048:
|80B048| DEC.w $7E2320
|80B04B| LDX.w $7E2320
|80B04E| LDA.b #$FF
|80B050| STA.w $7E2321,X

CODE_80B053:
|80B053| JMP.w ROUTINE_80AE15

;===================================================================================================

ROUTINE_80B056:
|80B056| LDA.b #$15
|80B058| STA.w $7E27E7
|80B05B| LDY.w $7E2000
|80B05E| LDA.w $7E211F,Y
|80B061| BEQ CODE_80B069

|80B063| CMP.b #$FF
|80B065| BEQ CODE_80B093

|80B067| BNE CODE_80B072

CODE_80B069:
|80B069| LDA.w $7E212F,Y
|80B06C| BEQ CODE_80B093

|80B06E| CMP.b #$FF
|80B070| BEQ CODE_80B093

CODE_80B072:
|80B072| LDX.w $7E2320
|80B075| LDA.b #$02
|80B077| STA.w $7E2321,X
|80B07A| LDA.b #$FF
|80B07C| STA.w $7E2322,X
|80B07F| INC.w $7E2320
|80B082| JSR ROUTINE_80B311
|80B085| BCC CODE_80B088

|80B087| RTS

CODE_80B088:
|80B088| DEC.w $7E2320
|80B08B| LDX.w $7E2320
|80B08E| LDA.b #$FF
|80B090| STA.w $7E2321,X

CODE_80B093:
|80B093| JMP.w ROUTINE_80AE98

;===================================================================================================

ROUTINE_80B096:
|80B096| LDA.b #$16
|80B098| STA.w $7E27E7
|80B09B| LDY.w $7E2000
|80B09E| LDA.w $7E211F,Y
|80B0A1| BEQ CODE_80B0A9

|80B0A3| CMP.b #$FF
|80B0A5| BEQ CODE_80B0D3

|80B0A7| BNE CODE_80B0B2

CODE_80B0A9:
|80B0A9| LDA.w $7E212F,Y
|80B0AC| BEQ CODE_80B0D3

|80B0AE| CMP.b #$FF
|80B0B0| BEQ CODE_80B0D3

CODE_80B0B2:
|80B0B2| LDX.w $7E2320
|80B0B5| LDA.b #$02
|80B0B7| STA.w $7E2321,X
|80B0BA| LDA.b #$FF
|80B0BC| STA.w $7E2322,X
|80B0BF| INC.w $7E2320
|80B0C2| JSR ROUTINE_80B311
|80B0C5| BCC CODE_80B0C8

|80B0C7| RTS

CODE_80B0C8:
|80B0C8| DEC.w $7E2320
|80B0CB| LDX.w $7E2320
|80B0CE| LDA.b #$FF
|80B0D0| STA.w $7E2321,X

CODE_80B0D3:
|80B0D3| JMP.w ROUTINE_80AF18

;===================================================================================================

ROUTINE_80B0D6:
|80B0D6| LDA.b #$17
|80B0D8| STA.w $7E27E7
|80B0DB| LDY.w $7E2000
|80B0DE| LDA.w $7E2121,Y
|80B0E1| BEQ CODE_80B0E9

|80B0E3| CMP.b #$FF
|80B0E5| BEQ CODE_80B113

|80B0E7| BNE CODE_80B0F2

CODE_80B0E9:
|80B0E9| LDA.w $7E2131,Y
|80B0EC| BEQ CODE_80B113

|80B0EE| CMP.b #$FF
|80B0F0| BEQ CODE_80B113

CODE_80B0F2:
|80B0F2| LDX.w $7E2320
|80B0F5| LDA.b #$01
|80B0F7| STA.w $7E2321,X
|80B0FA| LDA.b #$FF
|80B0FC| STA.w $7E2322,X
|80B0FF| INC.w $7E2320
|80B102| JSR ROUTINE_80B3E2
|80B105| BCC CODE_80B108

|80B107| RTS

CODE_80B108:
|80B108| DEC.w $7E2320
|80B10B| LDX.w $7E2320
|80B10E| LDA.b #$FF
|80B110| STA.w $7E2321,X

CODE_80B113:
|80B113| JMP.w ROUTINE_80AF9B

;===================================================================================================

ROUTINE_80B116:
|80B116| LDA.b #$00
|80B118| STA.w $7E27E6
|80B11B| LDA.w $7E27E8
|80B11E| ASL A
|80B11F| TAX
|80B120| LDA.l PTR16_80B12F,X
|80B124| STA.b $12
|80B126| LDA.l PTR16_80B130,X
|80B12A| STA.b $13
|80B12C| JMP.w ($0012)

PTR16_80B12F:
|80B12F| dw ROUTINE_80B153
|80B131| dw ROUTINE_80B158
|80B133| dw ROUTINE_80B17B
|80B135| dw ROUTINE_80B19B
|80B137| dw ROUTINE_80B1BB
|80B139| dw ROUTINE_80B1C0
|80B13B| dw ROUTINE_80B1E3
|80B13D| dw ROUTINE_80B203
|80B13F| dw ROUTINE_80B223
|80B141| dw ROUTINE_80B232
|80B143| dw ROUTINE_80B237
|80B145| dw ROUTINE_80B25A
|80B147| dw ROUTINE_80B27A
|80B149| dw ROUTINE_80B29A
|80B14B| dw ROUTINE_80B29F
|80B14D| dw ROUTINE_80B2C2
|80B14F| dw ROUTINE_80B2E2
|80B151| dw ROUTINE_80B302

;===================================================================================================

ROUTINE_80B153:
|80B153| LDA.b #$02
|80B155| JSR ROUTINE_80BA18

ROUTINE_80B158:
|80B158| LDA.b #$01
|80B15A| STA.w $7E27E8
|80B15D| LDY.w $7E2000
|80B160| LDA.w $7E211F,Y
|80B163| BEQ CODE_80B16B

|80B165| CMP.b #$FF
|80B167| BEQ ROUTINE_80B1BB

|80B169| BNE ROUTINE_80B17B

CODE_80B16B:
|80B16B| LDA.w $7E2320
|80B16E| BEQ CODE_80B176

|80B170| JSR ROUTINE_80B4D3
|80B173| BCC CODE_80B176

|80B175| RTS

CODE_80B176:
|80B176| JSR ROUTINE_80B8CC
|80B179| BRA ROUTINE_80B158

;===================================================================================================

ROUTINE_80B17B:
|80B17B| LDA.b #$02
|80B17D| STA.w $7E27E8
|80B180| LDY.w $7E2000
|80B183| LDA.w $7E210F,Y
|80B186| BEQ CODE_80B18E

|80B188| CMP.b #$FF
|80B18A| BEQ ROUTINE_80B1BB

|80B18C| BNE ROUTINE_80B19B

CODE_80B18E:
|80B18E| LDA.w $7E2320
|80B191| BEQ CODE_80B199

|80B193| JSR ROUTINE_80B4D3
|80B196| BCC CODE_80B199

|80B198| RTS

CODE_80B199:
|80B199| BRA ROUTINE_80B1BB

;===================================================================================================

ROUTINE_80B19B:
|80B19B| LDA.b #$03
|80B19D| STA.w $7E27E8
|80B1A0| LDY.w $7E2000
|80B1A3| LDA.w $7E20FF,Y
|80B1A6| BEQ CODE_80B1AE

|80B1A8| CMP.b #$FF
|80B1AA| BEQ ROUTINE_80B1BB

|80B1AC| BNE ROUTINE_80B1BB

CODE_80B1AE:
|80B1AE| LDA.w $7E2320
|80B1B1| BEQ CODE_80B1B9

|80B1B3| JSR ROUTINE_80B4D3
|80B1B6| BCC CODE_80B1B9

|80B1B8| RTS

CODE_80B1B9:
|80B1B9| BRA ROUTINE_80B1BB

;===================================================================================================

ROUTINE_80B1BB:
|80B1BB| LDA.b #$01
|80B1BD| JSR ROUTINE_80BA18

ROUTINE_80B1C0:
|80B1C0| LDA.b #$05
|80B1C2| STA.w $7E27E8
|80B1C5| LDY.w $7E2000
|80B1C8| LDA.w $7E2121,Y
|80B1CB| BEQ CODE_80B1D3

|80B1CD| CMP.b #$FF
|80B1CF| BEQ ROUTINE_80B223

|80B1D1| BNE ROUTINE_80B1E3

CODE_80B1D3:
|80B1D3| LDA.w $7E2320
|80B1D6| BEQ CODE_80B1DE

|80B1D8| JSR ROUTINE_80B50B
|80B1DB| BCC CODE_80B1DE

|80B1DD| RTS

CODE_80B1DE:
|80B1DE| JSR ROUTINE_80B971
|80B1E1| BRA ROUTINE_80B1C0

;===================================================================================================

ROUTINE_80B1E3:
|80B1E3| LDA.b #$06
|80B1E5| STA.w $7E27E8
|80B1E8| LDY.w $7E2000
|80B1EB| LDA.w $7E2111,Y
|80B1EE| BEQ CODE_80B1F6

|80B1F0| CMP.b #$FF
|80B1F2| BEQ ROUTINE_80B223

|80B1F4| BNE ROUTINE_80B203

CODE_80B1F6:
|80B1F6| LDA.w $7E2320
|80B1F9| BEQ CODE_80B201

|80B1FB| JSR ROUTINE_80B50B
|80B1FE| BCC CODE_80B201

|80B200| RTS

CODE_80B201:
|80B201| BRA ROUTINE_80B223

;===================================================================================================

ROUTINE_80B203:
|80B203| LDA.b #$07
|80B205| STA.w $7E27E8
|80B208| LDY.w $7E2000
|80B20B| LDA.w $7E2101,Y
|80B20E| BEQ CODE_80B216

|80B210| CMP.b #$FF
|80B212| BEQ ROUTINE_80B223

|80B214| BNE ROUTINE_80B223

CODE_80B216:
|80B216| LDA.w $7E2320
|80B219| BEQ CODE_80B221

|80B21B| JSR ROUTINE_80B50B
|80B21E| BCC CODE_80B221

|80B220| RTS

CODE_80B221:
|80B221| BRA ROUTINE_80B223

;===================================================================================================

ROUTINE_80B223:
|80B223| LDA.b #$08
|80B225| STA.w $7E27E8
|80B228| LDA.b #$00
|80B22A| JSR ROUTINE_80BA18
|80B22D| JSR ROUTINE_80B543
|80B230| SEC
|80B231| RTS

;===================================================================================================

ROUTINE_80B232:
|80B232| LDA.b #$01
|80B234| JSR ROUTINE_80BA18

ROUTINE_80B237:
|80B237| LDA.b #$0A
|80B239| STA.w $7E27E8
|80B23C| LDY.w $7E2000
|80B23F| LDA.w $7E2121,Y
|80B242| BEQ CODE_80B24A

|80B244| CMP.b #$FF
|80B246| BEQ ROUTINE_80B29A

|80B248| BNE ROUTINE_80B25A

CODE_80B24A:
|80B24A| LDA.w $7E2320
|80B24D| BEQ CODE_80B255

|80B24F| JSR ROUTINE_80B50B
|80B252| BCC CODE_80B255

|80B254| RTS

CODE_80B255:
|80B255| JSR ROUTINE_80B971
|80B258| BRA ROUTINE_80B237

;===================================================================================================

ROUTINE_80B25A:
|80B25A| LDA.b #$0B
|80B25C| STA.w $7E27E8
|80B25F| LDY.w $7E2000
|80B262| LDA.w $7E2111,Y
|80B265| BEQ CODE_80B26D

|80B267| CMP.b #$FF
|80B269| BEQ ROUTINE_80B29A

|80B26B| BNE ROUTINE_80B27A

CODE_80B26D:
|80B26D| LDA.w $7E2320
|80B270| BEQ CODE_80B278

|80B272| JSR ROUTINE_80B50B
|80B275| BCC CODE_80B278

|80B277| RTS

CODE_80B278:
|80B278| BRA ROUTINE_80B29A

;===================================================================================================

ROUTINE_80B27A:
|80B27A| LDA.b #$0C
|80B27C| STA.w $7E27E8
|80B27F| LDY.w $7E2000
|80B282| LDA.w $7E2101,Y
|80B285| BEQ CODE_80B28D

|80B287| CMP.b #$FF
|80B289| BEQ ROUTINE_80B29A

|80B28B| BNE ROUTINE_80B29A

CODE_80B28D:
|80B28D| LDA.w $7E2320
|80B290| BEQ CODE_80B298

|80B292| JSR ROUTINE_80B50B
|80B295| BCC CODE_80B298

|80B297| RTS

CODE_80B298:
|80B298| BRA ROUTINE_80B29A

;===================================================================================================

ROUTINE_80B29A:
|80B29A| LDA.b #$02
|80B29C| JSR ROUTINE_80BA18

ROUTINE_80B29F:
|80B29F| LDA.b #$0E
|80B2A1| STA.w $7E27E8
|80B2A4| LDY.w $7E2000
|80B2A7| LDA.w $7E211F,Y
|80B2AA| BEQ CODE_80B2B2

|80B2AC| CMP.b #$FF
|80B2AE| BEQ ROUTINE_80B302

|80B2B0| BNE ROUTINE_80B2C2

CODE_80B2B2:
|80B2B2| LDA.w $7E2320
|80B2B5| BEQ CODE_80B2BD

|80B2B7| JSR ROUTINE_80B4D3
|80B2BA| BCC CODE_80B2BD

|80B2BC| RTS

CODE_80B2BD:
|80B2BD| JSR ROUTINE_80B8CC
|80B2C0| BRA ROUTINE_80B29F

;===================================================================================================

ROUTINE_80B2C2:
|80B2C2| LDA.b #$0F
|80B2C4| STA.w $7E27E8
|80B2C7| LDY.w $7E2000
|80B2CA| LDA.w $7E210F,Y
|80B2CD| BEQ CODE_80B2D5

|80B2CF| CMP.b #$FF
|80B2D1| BEQ ROUTINE_80B302

|80B2D3| BNE ROUTINE_80B2E2

CODE_80B2D5:
|80B2D5| LDA.w $7E2320
|80B2D8| BEQ CODE_80B2E0

|80B2DA| JSR ROUTINE_80B4D3
|80B2DD| BCC CODE_80B2E0

|80B2DF| RTS

CODE_80B2E0:
|80B2E0| BRA ROUTINE_80B302

;===================================================================================================

ROUTINE_80B2E2:
|80B2E2| LDA.b #$10
|80B2E4| STA.w $7E27E8
|80B2E7| LDY.w $7E2000
|80B2EA| LDA.w $7E20FF,Y
|80B2ED| BEQ CODE_80B2F5

|80B2EF| CMP.b #$FF
|80B2F1| BEQ ROUTINE_80B302

|80B2F3| BNE ROUTINE_80B302

CODE_80B2F5:
|80B2F5| LDA.w $7E2320
|80B2F8| BEQ CODE_80B300

|80B2FA| JSR ROUTINE_80B4D3
|80B2FD| BCC CODE_80B300

|80B2FF| RTS

CODE_80B300:
|80B300| BRA ROUTINE_80B302

;===================================================================================================

ROUTINE_80B302:
|80B302| LDA.b #$11
|80B304| STA.w $7E27E8
|80B307| LDA.b #$00
|80B309| JSR ROUTINE_80BA18
|80B30C| JSR ROUTINE_80B543
|80B30F| SEC
|80B310| RTS

;===================================================================================================

ROUTINE_80B311:
|80B311| LDY.w $7E2000
|80B314| LDA.w $081F,Y
|80B317| BNE CODE_80B31C

|80B319| JMP.w CODE_80B382

CODE_80B31C:
|80B31C| LDA.w $080F,Y
|80B31F| BNE CODE_80B324

|80B321| JMP.w CODE_80B382

CODE_80B324:
|80B324| LDA.b #$00
|80B326| STA.w $7E27F0
|80B329| LDX.b #$02
|80B32B| JSR ROUTINE_80BB71
|80B32E| BCC CODE_80B382

|80B330| LDA.b #$10
|80B332| JSR ROUTINE_80BAE4
|80B335| BCC CODE_80B338

|80B337| RTS

CODE_80B338:
|80B338| LDX.w $7E2751
|80B33B| LDA.w $7E2000
|80B33E| STA.w $7E23E1,X
|80B341| LDA.b #$20
|80B343| STA.w $7E23E9,X
|80B346| INC.w $7E27E6
|80B349| JSR ROUTINE_80BD2E
|80B34C| LDY.w $1416
|80B34F| LDA.b #$00
|80B351| STA.w $7E2120,Y
|80B354| LDY.w $7E2000
|80B357| LDA.b #$07
|80B359| STA.w $7E2120,Y
|80B35C| LDX.b #$02
|80B35E| LDA.b #$00
|80B360| JSR ROUTINE_80BD69
|80B363| JSR ROUTINE_80B4B3
|80B366| BCC CODE_80B369

|80B368| RTS

CODE_80B369:
|80B369| JSR ROUTINE_80BEAC
|80B36C| JSR ROUTINE_80B574
|80B36F| JSR ROUTINE_80BD2E
|80B372| LDY.w $1416
|80B375| LDA.b #$00
|80B377| STA.w $7E2120,Y
|80B37A| LDY.w $7E2000
|80B37D| LDA.b #$07
|80B37F| STA.w $7E2120,Y

CODE_80B382:
|80B382| LDA.b #$00
|80B384| STA.w $7E27F0
|80B387| LDX.b #$02
|80B389| JSR ROUTINE_80BBC0
|80B38C| BCC CODE_80B3E0

|80B38E| LDA.b #$20
|80B390| JSR ROUTINE_80BAE4
|80B393| BCC CODE_80B396

|80B395| RTS

CODE_80B396:
|80B396| LDX.w $7E2751
|80B399| LDA.w $7E2000
|80B39C| STA.w $7E23E1,X
|80B39F| LDA.b #$21
|80B3A1| STA.w $7E23E9,X
|80B3A4| INC.w $7E27E6
|80B3A7| JSR ROUTINE_80BD2E
|80B3AA| LDY.w $1416
|80B3AD| LDA.b #$00
|80B3AF| STA.w $7E2120,Y
|80B3B2| LDY.w $7E2000
|80B3B5| LDA.b #$07
|80B3B7| STA.w $7E2120,Y
|80B3BA| LDX.b #$02
|80B3BC| LDA.b #$01
|80B3BE| JSR ROUTINE_80BD69
|80B3C1| JSR ROUTINE_80B4B3
|80B3C4| BCC CODE_80B3C7

|80B3C6| RTS

CODE_80B3C7:
|80B3C7| JSR ROUTINE_80BEAC
|80B3CA| JSR ROUTINE_80B574
|80B3CD| JSR ROUTINE_80BD2E
|80B3D0| LDY.w $1416
|80B3D3| LDA.b #$00
|80B3D5| STA.w $7E2120,Y
|80B3D8| LDY.w $7E2000
|80B3DB| LDA.b #$07
|80B3DD| STA.w $7E2120,Y

CODE_80B3E0:
|80B3E0| CLC
|80B3E1| RTS

;===================================================================================================

ROUTINE_80B3E2:
|80B3E2| LDY.w $7E2000
|80B3E5| LDA.w $0821,Y
|80B3E8| BNE CODE_80B3ED

|80B3EA| JMP.w CODE_80B453

CODE_80B3ED:
|80B3ED| LDA.w $0811,Y
|80B3F0| BNE CODE_80B3F5

|80B3F2| JMP.w CODE_80B453

CODE_80B3F5:
|80B3F5| LDA.b #$00
|80B3F7| STA.w $7E27F0
|80B3FA| LDX.b #$01
|80B3FC| JSR ROUTINE_80BB71
|80B3FF| BCC CODE_80B453

|80B401| LDA.b #$10
|80B403| JSR ROUTINE_80BAE4
|80B406| BCC CODE_80B409

|80B408| RTS

CODE_80B409:
|80B409| LDX.w $7E2751
|80B40C| LDA.w $7E2000
|80B40F| STA.w $7E23E1,X
|80B412| LDA.b #$10
|80B414| STA.w $7E23E9,X
|80B417| INC.w $7E27E6
|80B41A| JSR ROUTINE_80BD2E
|80B41D| LDY.w $1416
|80B420| LDA.b #$00
|80B422| STA.w $7E2120,Y
|80B425| LDY.w $7E2000
|80B428| LDA.b #$07
|80B42A| STA.w $7E2120,Y
|80B42D| LDX.b #$01
|80B42F| LDA.b #$00
|80B431| JSR ROUTINE_80BD69
|80B434| JSR ROUTINE_80B4B3
|80B437| BCC CODE_80B43A

|80B439| RTS

CODE_80B43A:
|80B43A| JSR ROUTINE_80BEAC
|80B43D| JSR ROUTINE_80B574
|80B440| JSR ROUTINE_80BD2E
|80B443| LDY.w $1416
|80B446| LDA.b #$00
|80B448| STA.w $7E2120,Y
|80B44B| LDY.w $7E2000
|80B44E| LDA.b #$07
|80B450| STA.w $7E2120,Y

CODE_80B453:
|80B453| LDA.b #$00
|80B455| STA.w $7E27F0
|80B458| LDX.b #$01
|80B45A| JSR ROUTINE_80BBC0
|80B45D| BCC CODE_80B4B1

|80B45F| LDA.b #$20
|80B461| JSR ROUTINE_80BAE4
|80B464| BCC CODE_80B467

|80B466| RTS

CODE_80B467:
|80B467| LDX.w $7E2751
|80B46A| LDA.w $7E2000
|80B46D| STA.w $7E23E1,X
|80B470| LDA.b #$11
|80B472| STA.w $7E23E9,X
|80B475| INC.w $7E27E6
|80B478| JSR ROUTINE_80BD2E
|80B47B| LDY.w $1416
|80B47E| LDA.b #$00
|80B480| STA.w $7E2120,Y
|80B483| LDY.w $7E2000
|80B486| LDA.b #$07
|80B488| STA.w $7E2120,Y
|80B48B| LDX.b #$01
|80B48D| LDA.b #$01
|80B48F| JSR ROUTINE_80BD69
|80B492| JSR ROUTINE_80B4B3
|80B495| BCC CODE_80B498

|80B497| RTS

CODE_80B498:
|80B498| JSR ROUTINE_80BEAC
|80B49B| JSR ROUTINE_80B574
|80B49E| JSR ROUTINE_80BD2E
|80B4A1| LDY.w $1416
|80B4A4| LDA.b #$00
|80B4A6| STA.w $7E2120,Y
|80B4A9| LDY.w $7E2000
|80B4AC| LDA.b #$07
|80B4AE| STA.w $7E2120,Y

CODE_80B4B1:
|80B4B1| CLC
|80B4B2| RTS

;===================================================================================================

ROUTINE_80B4B3:
|80B4B3| LDY.w $7E2000

CODE_80B4B6:
|80B4B6| LDA.w $7E2110,Y
|80B4B9| BEQ CODE_80B4D1

|80B4BB| CMP.b #$FF
|80B4BD| BEQ CODE_80B4D1

|80B4BF| CMP.b #$01
|80B4C1| BNE CODE_80B4CA

|80B4C3| LDA.b #$01
|80B4C5| STA.w $7E27F0
|80B4C8| SEC
|80B4C9| RTS

CODE_80B4CA:
|80B4CA| TYA
|80B4CB| SEC
|80B4CC| SBC.b #$10
|80B4CE| TAY
|80B4CF| BRA CODE_80B4B6

CODE_80B4D1:
|80B4D1| CLC
|80B4D2| RTS

;===================================================================================================

ROUTINE_80B4D3:
|80B4D3| LDX.b #$02
|80B4D5| JSR ROUTINE_80BBED
|80B4D8| BCC CODE_80B509

|80B4DA| LDA.b #$10
|80B4DC| JSR ROUTINE_80BB3E
|80B4DF| BCC CODE_80B4E2

|80B4E1| RTS

CODE_80B4E2:
|80B4E2| LDX.w $7E2752
|80B4E5| LDA.w $7E2000
|80B4E8| STA.w $7E24F1,X
|80B4EB| LDA.b #$22
|80B4ED| STA.w $7E2501,X
|80B4F0| INC.w $7E27E6
|80B4F3| JSR ROUTINE_80C39C
|80B4F6| LDX.b #$02
|80B4F8| LDA.b #$02
|80B4FA| LDY.w $7E2000
|80B4FD| JSR ROUTINE_80C3CB
|80B500| JSR ROUTINE_80C4C4
|80B503| JSR ROUTINE_80C500
|80B506| JSR ROUTINE_80B622

CODE_80B509:
|80B509| CLC
|80B50A| RTS

;===================================================================================================

ROUTINE_80B50B:
|80B50B| LDX.b #$01
|80B50D| JSR ROUTINE_80BBED
|80B510| BCC CODE_80B541

|80B512| LDA.b #$10
|80B514| JSR ROUTINE_80BB3E
|80B517| BCC CODE_80B51A

|80B519| RTS

CODE_80B51A:
|80B51A| LDX.w $7E2752
|80B51D| LDA.w $7E2000
|80B520| STA.w $7E24F1,X
|80B523| LDA.b #$12
|80B525| STA.w $7E2501,X
|80B528| INC.w $7E27E6
|80B52B| JSR ROUTINE_80C39C
|80B52E| LDX.b #$01
|80B530| LDA.b #$02
|80B532| LDY.w $7E2000
|80B535| JSR ROUTINE_80C3CB
|80B538| JSR ROUTINE_80C4C4
|80B53B| JSR ROUTINE_80C500
|80B53E| JSR ROUTINE_80B622

CODE_80B541:
|80B541| CLC
|80B542| RTS

;===================================================================================================

ROUTINE_80B543:
|80B543| LDA.b #$30
|80B545| JSR ROUTINE_80BB3E
|80B548| BCC CODE_80B54B

|80B54A| RTS

CODE_80B54B:
|80B54B| LDX.w $7E2752
|80B54E| LDA.w $7E2000
|80B551| STA.w $7E24F1,X
|80B554| LDA.b #$03
|80B556| STA.w $7E2501,X
|80B559| INC.w $7E27E6
|80B55C| JSR ROUTINE_80C39C
|80B55F| LDX.b #$02
|80B561| LDA.b #$03
|80B563| LDY.w $7E2000
|80B566| JSR ROUTINE_80C3CB
|80B569| JSR ROUTINE_80C4C4
|80B56C| JSR ROUTINE_80C500
|80B56F| JSR ROUTINE_80B622
|80B572| CLC
|80B573| RTS

;===================================================================================================

ROUTINE_80B574:
|80B574| PHY
|80B575| LDY.w $7E2751
|80B578| LDA.w $7E2331
|80B57B| CLC
|80B57C| ADC.w $7E2332
|80B57F| ADC.w $7E2333
|80B582| ADC.w $7E2334
|80B585| ADC.w $7E2335
|80B588| ADC.w $7E2336
|80B58B| ADC.w $7E2337
|80B58E| ADC.w $7E2338
|80B591| STA.w $7E26C1,Y
|80B594| LDA.w $7E2339
|80B597| CLC
|80B598| ADC.w $7E233A
|80B59B| ADC.w $7E233B
|80B59E| ADC.w $7E233C
|80B5A1| ADC.w $7E233D
|80B5A4| ADC.w $7E233E
|80B5A7| ADC.w $7E233F
|80B5AA| ADC.w $7E2340
|80B5AD| STA.w $7E26C9,Y
|80B5B0| LDA.w $7E2341
|80B5B3| CLC
|80B5B4| ADC.w $7E2342
|80B5B7| ADC.w $7E2343
|80B5BA| ADC.w $7E2344
|80B5BD| ADC.w $7E2345
|80B5C0| ADC.w $7E2346
|80B5C3| ADC.w $7E2347
|80B5C6| ADC.w $7E2348
|80B5C9| STA.w $7E26D1,Y
|80B5CC| LDA.w $7E2349
|80B5CF| CLC
|80B5D0| ADC.w $7E234A
|80B5D3| ADC.w $7E234B
|80B5D6| ADC.w $7E234C
|80B5D9| ADC.w $7E234D
|80B5DC| ADC.w $7E234E
|80B5DF| ADC.w $7E234F
|80B5E2| ADC.w $7E2350
|80B5E5| STA.w $7E26D9,Y
|80B5E8| LDA.w $7E2351
|80B5EB| CLC
|80B5EC| ADC.w $7E2352
|80B5EF| ADC.w $7E2353
|80B5F2| ADC.w $7E2354
|80B5F5| ADC.w $7E2355
|80B5F8| ADC.w $7E2356
|80B5FB| ADC.w $7E2357
|80B5FE| ADC.w $7E2358
|80B601| STA.w $7E26E1,Y
|80B604| LDA.w $7E2359
|80B607| CLC
|80B608| ADC.w $7E235A
|80B60B| ADC.w $7E235B
|80B60E| ADC.w $7E235C
|80B611| ADC.w $7E235D
|80B614| ADC.w $7E235E
|80B617| ADC.w $7E235F
|80B61A| ADC.w $7E2360
|80B61D| STA.w $7E26E9,Y
|80B620| PLY
|80B621| RTS

;===================================================================================================

ROUTINE_80B622:
|80B622| PHY
|80B623| LDX.w $7E2751
|80B626| LDY.w $7E2752
|80B629| LDA.w $7E2331
|80B62C| CLC
|80B62D| ADC.w $7E2332
|80B630| ADC.w $7E2333
|80B633| ADC.w $7E2334
|80B636| ADC.w $7E2335
|80B639| ADC.w $7E2336
|80B63C| ADC.w $7E2337
|80B63F| ADC.w $7E2338
|80B642| STA.w $7E26F1,Y
|80B645| LDA.w $7E2339
|80B648| CLC
|80B649| ADC.w $7E233A
|80B64C| ADC.w $7E233B
|80B64F| ADC.w $7E233C
|80B652| ADC.w $7E233D
|80B655| ADC.w $7E233E
|80B658| ADC.w $7E233F
|80B65B| ADC.w $7E2340
|80B65E| STA.w $7E2721,Y
|80B661| LDA.w $7E26F1,Y
|80B664| CMP.w $7E2691,X
|80B667| BNE CODE_80B675

|80B669| LDA.w $7E2721,Y
|80B66C| CMP.w $7E2699,X
|80B66F| BEQ CODE_80B69D

|80B671| BCC CODE_80B677

|80B673| BCS CODE_80B69D

CODE_80B675:
|80B675| BCC CODE_80B69D

CODE_80B677:
|80B677| LDA.w $7E26F1,Y
|80B67A| STA.w $7E2691,X
|80B67D| LDA.w $7E2721,Y
|80B680| STA.w $7E2699,X
|80B683| TXA
|80B684| ASL A
|80B685| ASL A
|80B686| ASL A
|80B687| ASL A
|80B688| TAX
|80B689| TYA
|80B68A| ASL A
|80B68B| ASL A
|80B68C| ASL A
|80B68D| ASL A
|80B68E| TAY

CODE_80B68F:
|80B68F| LDA.w $7E23F1,Y
|80B692| STA.w $7E2511,X
|80B695| CMP.b #$FF
|80B697| BEQ CODE_80B69D

|80B699| INX
|80B69A| INY
|80B69B| BRA CODE_80B68F

CODE_80B69D:
|80B69D| LDX.w $7E2751
|80B6A0| LDY.w $7E2752
|80B6A3| LDA.w $7E2341
|80B6A6| CLC
|80B6A7| ADC.w $7E2342
|80B6AA| ADC.w $7E2343
|80B6AD| ADC.w $7E2344
|80B6B0| ADC.w $7E2345
|80B6B3| ADC.w $7E2346
|80B6B6| ADC.w $7E2347
|80B6B9| ADC.w $7E2348
|80B6BC| STA.w $7E2701,Y
|80B6BF| LDA.w $7E2349
|80B6C2| CLC
|80B6C3| ADC.w $7E234A
|80B6C6| ADC.w $7E234B
|80B6C9| ADC.w $7E234C
|80B6CC| ADC.w $7E234D
|80B6CF| ADC.w $7E234E
|80B6D2| ADC.w $7E234F
|80B6D5| ADC.w $7E2350
|80B6D8| STA.w $7E2731,Y
|80B6DB| LDA.w $7E2701,Y
|80B6DE| CMP.w $7E26A1,X
|80B6E1| BNE CODE_80B6EF

|80B6E3| LDA.w $7E2731,Y
|80B6E6| CMP.w $7E26A9,X
|80B6E9| BEQ CODE_80B717

|80B6EB| BCC CODE_80B6F1

|80B6ED| BCS CODE_80B717

CODE_80B6EF:
|80B6EF| BCC CODE_80B717

CODE_80B6F1:
|80B6F1| LDA.w $7E2701,Y
|80B6F4| STA.w $7E26A1,X
|80B6F7| LDA.w $7E2731,Y
|80B6FA| STA.w $7E26A9,X
|80B6FD| TXA
|80B6FE| ASL A
|80B6FF| ASL A
|80B700| ASL A
|80B701| ASL A
|80B702| TAX
|80B703| TYA
|80B704| ASL A
|80B705| ASL A
|80B706| ASL A
|80B707| ASL A
|80B708| TAY

CODE_80B709:
|80B709| LDA.w $7E23F1,Y
|80B70C| STA.w $7E2591,X
|80B70F| CMP.b #$FF
|80B711| BEQ CODE_80B717

|80B713| INX
|80B714| INY
|80B715| BRA CODE_80B709

CODE_80B717:
|80B717| LDX.w $7E2751
|80B71A| LDY.w $7E2752
|80B71D| LDA.w $7E2351
|80B720| CLC
|80B721| ADC.w $7E2352
|80B724| ADC.w $7E2353
|80B727| ADC.w $7E2354
|80B72A| ADC.w $7E2355
|80B72D| ADC.w $7E2356
|80B730| ADC.w $7E2357
|80B733| ADC.w $7E2358
|80B736| STA.w $7E2711,Y
|80B739| LDA.w $7E2359
|80B73C| CLC
|80B73D| ADC.w $7E235A
|80B740| ADC.w $7E235B
|80B743| ADC.w $7E235C
|80B746| ADC.w $7E235D
|80B749| ADC.w $7E235E
|80B74C| ADC.w $7E235F
|80B74F| ADC.w $7E2360
|80B752| STA.w $7E2741,Y
|80B755| LDA.w $7E2711,Y
|80B758| CMP.w $7E26B1,X
|80B75B| BNE CODE_80B769

|80B75D| LDA.w $7E2741,Y
|80B760| CMP.w $7E26B9,X
|80B763| BEQ CODE_80B791

|80B765| BCC CODE_80B76B

|80B767| BCS CODE_80B791

CODE_80B769:
|80B769| BCC CODE_80B791

CODE_80B76B:
|80B76B| LDA.w $7E2711,Y
|80B76E| STA.w $7E26B1,X
|80B771| LDA.w $7E2741,Y
|80B774| STA.w $7E26B9,X
|80B777| TXA
|80B778| ASL A
|80B779| ASL A
|80B77A| ASL A
|80B77B| ASL A
|80B77C| TAX
|80B77D| TYA
|80B77E| ASL A
|80B77F| ASL A
|80B780| ASL A
|80B781| ASL A
|80B782| TAY

CODE_80B783:
|80B783| LDA.w $7E23F1,Y
|80B786| STA.w $7E2611,X
|80B789| CMP.b #$FF
|80B78B| BEQ CODE_80B791

|80B78D| INX
|80B78E| INY
|80B78F| BRA CODE_80B783

CODE_80B791:
|80B791| PLY
|80B792| RTS

;===================================================================================================

ROUTINE_80B793:
|80B793| PHX
|80B794| PHY
|80B795| LDY.w $7E2000
|80B798| LDA.w $7E2120,Y
|80B79B| STA.w $7E211F,Y
|80B79E| LDA.b #$00
|80B7A0| STA.w $7E2120,Y
|80B7A3| LDY.w $7E2000
|80B7A6| TYA
|80B7A7| SEC
|80B7A8| SBC.b #$01
|80B7AA| TAY
|80B7AB| STY.w $7E2000
|80B7AE| LDX.w $7E2320
|80B7B1| LDA.b #$60
|80B7B3| STA.w $7E2321,X
|80B7B6| LDA.b #$FF
|80B7B8| STA.w $7E2322,X
|80B7BB| INC.w $7E2320
|80B7BE| PLY
|80B7BF| PLX
|80B7C0| RTS

;===================================================================================================

ROUTINE_80B7C1:
|80B7C1| PHX
|80B7C2| PHY
|80B7C3| LDY.w $7E2000
|80B7C6| LDA.w $7E2120,Y
|80B7C9| STA.w $7E2121,Y
|80B7CC| LDA.b #$00
|80B7CE| STA.w $7E2120,Y
|80B7D1| LDY.w $7E2000
|80B7D4| TYA
|80B7D5| CLC
|80B7D6| ADC.b #$01
|80B7D8| TAY
|80B7D9| STY.w $7E2000
|80B7DC| LDX.w $7E2320
|80B7DF| LDA.b #$70
|80B7E1| STA.w $7E2321,X
|80B7E4| LDA.b #$FF
|80B7E6| STA.w $7E2322,X
|80B7E9| INC.w $7E2320
|80B7EC| PLY
|80B7ED| PLX
|80B7EE| RTS

;===================================================================================================

ROUTINE_80B7EF:
|80B7EF| PHX
|80B7F0| PHY
|80B7F1| LDY.w $7E2000
|80B7F4| LDA.w $7E2120,Y
|80B7F7| STA.w $7E2110,Y
|80B7FA| LDA.b #$00
|80B7FC| STA.w $7E2120,Y
|80B7FF| LDY.w $7E2000
|80B802| TYA
|80B803| SEC
|80B804| SBC.b #$10
|80B806| TAY
|80B807| STY.w $7E2000
|80B80A| LDX.w $7E2320
|80B80D| LDA.b #$40
|80B80F| STA.w $7E2321,X
|80B812| LDA.b #$FF
|80B814| STA.w $7E2322,X
|80B817| INC.w $7E2320
|80B81A| PLY
|80B81B| PLX
|80B81C| RTS

;===================================================================================================

ROUTINE_80B81D:
|80B81D| PHX
|80B81E| PHY
|80B81F| LDY.w $7E2000
|80B822| LDA.w $7E2120,Y
|80B825| STA.w $7E2110,Y
|80B828| LDA.b #$00
|80B82A| STA.w $7E2120,Y
|80B82D| LDY.w $7E2000
|80B830| TYA
|80B831| SEC
|80B832| SBC.b #$10
|80B834| TAY
|80B835| STY.w $7E2000
|80B838| LDX.w $7E2320
|80B83B| LDA.b #$50
|80B83D| STA.w $7E2321,X
|80B840| LDA.b #$FF
|80B842| STA.w $7E2322,X
|80B845| INC.w $7E2320
|80B848| PLY
|80B849| PLX
|80B84A| RTS

;===================================================================================================

ROUTINE_80B84B:
|80B84B| PHX
|80B84C| LDX.w $7E2320
|80B84F| LDA.b #$00
|80B851| STA.w $7E2321,X
|80B854| LDA.b #$80
|80B856| STA.w $7E2322,X
|80B859| LDA.b #$FF
|80B85B| STA.w $7E2323,X
|80B85E| INC.w $7E2320
|80B861| INC.w $7E2320
|80B864| PLX
|80B865| RTS

;===================================================================================================

ROUTINE_80B866:
|80B866| PHX
|80B867| LDX.w $7E2320
|80B86A| LDA.b #$00
|80B86C| STA.w $7E2321,X
|80B86F| LDA.b #$90
|80B871| STA.w $7E2322,X
|80B874| LDA.b #$FF
|80B876| STA.w $7E2323,X
|80B879| INC.w $7E2320
|80B87C| INC.w $7E2320
|80B87F| PLX
|80B880| RTS

CODE_80B881:
|80B881| PHX
|80B882| LDX.w $7E2320
|80B885| LDA.b #$02
|80B887| STA.w $7E2321,X
|80B88A| LDA.b #$FF
|80B88C| STA.w $7E2322,X
|80B88F| INC.w $7E2320
|80B892| PLX
|80B893| RTS

;===================================================================================================

ROUTINE_80B894:
|80B894| PHX
|80B895| PHY
|80B896| LDY.w $7E2000
|80B899| LDA.w $7E2120,Y
|80B89C| STA.w $7E211F,Y
|80B89F| LDA.b #$00
|80B8A1| STA.w $7E2120,Y
|80B8A4| DEC.w $7E2000
|80B8A7| LDY.w $7E2000

CODE_80B8AA:
|80B8AA| LDA.w $7E2130,Y
|80B8AD| BNE CODE_80B8C8

|80B8AF| LDA.w $7E2000
|80B8B2| CLC
|80B8B3| ADC.b #$10
|80B8B5| STA.w $7E2000
|80B8B8| LDY.w $7E2000
|80B8BB| LDA.w $7E2110,Y
|80B8BE| STA.w $7E2120,Y
|80B8C1| LDA.b #$00
|80B8C3| STA.w $7E2110,Y
|80B8C6| BRA CODE_80B8AA

CODE_80B8C8:
|80B8C8| PLY
|80B8C9| PLX
|80B8CA| BRA CODE_80B881

;===================================================================================================

ROUTINE_80B8CC:
|80B8CC| PHX
|80B8CD| PHY
|80B8CE| LDY.w $7E2000

CODE_80B8D1:
|80B8D1| LDA.w $7E2120,Y
|80B8D4| BEQ CODE_80B8ED

|80B8D6| LDA.w $7E211F,Y
|80B8D9| BNE CODE_80B8ED

|80B8DB| LDA.w $7E2120,Y
|80B8DE| STA.w $7E211F,Y
|80B8E1| LDA.b #$00
|80B8E3| STA.w $7E2120,Y
|80B8E6| TYA
|80B8E7| SEC
|80B8E8| SBC.b #$10
|80B8EA| TAY
|80B8EB| BRA CODE_80B8D1

CODE_80B8ED:
|80B8ED| DEC.w $7E2000
|80B8F0| LDY.w $7E2000

CODE_80B8F3:
|80B8F3| LDA.w $7E2130,Y
|80B8F6| BNE CODE_80B921

|80B8F8| LDA.w $7E2000
|80B8FB| CLC
|80B8FC| ADC.b #$10
|80B8FE| STA.w $7E2000
|80B901| LDY.w $7E2000

CODE_80B904:
|80B904| LDA.w $7E2110,Y
|80B907| BEQ CODE_80B91C

|80B909| CMP.b #$FF
|80B90B| BEQ CODE_80B91C

|80B90D| STA.w $7E2120,Y
|80B910| LDA.b #$00
|80B912| STA.w $7E2110,Y
|80B915| TYA
|80B916| SEC
|80B917| SBC.b #$10
|80B919| TAY
|80B91A| BRA CODE_80B904

CODE_80B91C:
|80B91C| LDY.w $7E2000
|80B91F| BRA CODE_80B8F3

CODE_80B921:
|80B921| PLY
|80B922| PLX
|80B923| JMP.w CODE_80B881

CODE_80B926:
|80B926| PHX
|80B927| LDX.w $7E2320
|80B92A| LDA.b #$01
|80B92C| STA.w $7E2321,X
|80B92F| LDA.b #$FF
|80B931| STA.w $7E2322,X
|80B934| INC.w $7E2320
|80B937| PLX
|80B938| RTS

;===================================================================================================

ROUTINE_80B939:
|80B939| PHX
|80B93A| PHY
|80B93B| LDY.w $7E2000
|80B93E| LDA.w $7E2120,Y
|80B941| STA.w $7E2121,Y
|80B944| LDA.b #$00
|80B946| STA.w $7E2120,Y
|80B949| INC.w $7E2000
|80B94C| LDY.w $7E2000

CODE_80B94F:
|80B94F| LDA.w $7E2130,Y
|80B952| BNE CODE_80B96D

|80B954| LDA.w $7E2000
|80B957| CLC
|80B958| ADC.b #$10
|80B95A| STA.w $7E2000
|80B95D| LDY.w $7E2000
|80B960| LDA.w $7E2110,Y
|80B963| STA.w $7E2120,Y
|80B966| LDA.b #$00
|80B968| STA.w $7E2110,Y
|80B96B| BRA CODE_80B94F

CODE_80B96D:
|80B96D| PLY
|80B96E| PLX
|80B96F| BRA CODE_80B926

;===================================================================================================

ROUTINE_80B971:
|80B971| PHX
|80B972| PHY
|80B973| LDY.w $7E2000

CODE_80B976:
|80B976| LDA.w $7E2120,Y
|80B979| BEQ CODE_80B992

|80B97B| LDA.w $7E2121,Y
|80B97E| BNE CODE_80B992

|80B980| LDA.w $7E2120,Y
|80B983| STA.w $7E2121,Y
|80B986| LDA.b #$00
|80B988| STA.w $7E2120,Y
|80B98B| TYA
|80B98C| SEC
|80B98D| SBC.b #$10
|80B98F| TAY
|80B990| BRA CODE_80B976

CODE_80B992:
|80B992| INC.w $7E2000
|80B995| LDY.w $7E2000

CODE_80B998:
|80B998| LDA.w $7E2130,Y
|80B99B| BNE CODE_80B9C6

|80B99D| LDA.w $7E2000
|80B9A0| CLC
|80B9A1| ADC.b #$10
|80B9A3| STA.w $7E2000
|80B9A6| LDY.w $7E2000

CODE_80B9A9:
|80B9A9| LDA.w $7E2110,Y
|80B9AC| BEQ CODE_80B9C1

|80B9AE| CMP.b #$FF
|80B9B0| BEQ CODE_80B9C1

|80B9B2| STA.w $7E2120,Y
|80B9B5| LDA.b #$00
|80B9B7| STA.w $7E2110,Y
|80B9BA| TYA
|80B9BB| SEC
|80B9BC| SBC.b #$10
|80B9BE| TAY
|80B9BF| BRA CODE_80B9A9

CODE_80B9C1:
|80B9C1| LDY.w $7E2000
|80B9C4| BRA CODE_80B998

CODE_80B9C6:
|80B9C6| PLY
|80B9C7| PLX
|80B9C8| JMP.w CODE_80B926

;===================================================================================================

ROUTINE_80B9CB:
|80B9CB| CMP.b #$01
|80B9CD| BEQ CODE_80B9E7

|80B9CF| LDA.w $7E27DE
|80B9D2| CMP.b #$01
|80B9D4| BNE CODE_80B9FF

|80B9D6| LDA.b #$02
|80B9D8| STA.w $7E2321
|80B9DB| LDA.b #$FF
|80B9DD| STA.w $7E2322
|80B9E0| LDA.b #$01
|80B9E2| STA.w $7E2320
|80B9E5| BRA CODE_80BA09

CODE_80B9E7:
|80B9E7| LDA.w $7E27DE
|80B9EA| CMP.b #$02
|80B9EC| BNE CODE_80B9FF

|80B9EE| LDA.b #$01
|80B9F0| STA.w $7E2321
|80B9F3| LDA.b #$FF
|80B9F5| STA.w $7E2322
|80B9F8| LDA.b #$01
|80B9FA| STA.w $7E2320
|80B9FD| BRA CODE_80BA09

CODE_80B9FF:
|80B9FF| LDA.b #$00
|80BA01| STA.w $7E2320
|80BA04| LDA.b #$FF
|80BA06| STA.w $7E2321

CODE_80BA09:
|80BA09| JSR ROUTINE_80BD2E
|80BA0C| LDA.w $1416
|80BA0F| STA.w $7E2000
|80BA12| LDA.b #$01
|80BA14| STA.w $7E27EF
|80BA17| RTS

;===================================================================================================

ROUTINE_80BA18:
|80BA18| PHA
|80BA19| LDX.w $7E2751
|80BA1C| LDA.w $7E23E9,X
|80BA1F| LSR A
|80BA20| LSR A
|80BA21| LSR A
|80BA22| LSR A
|80BA23| AND.b #$0F
|80BA25| STA.w $7E27DE
|80BA28| PLA
|80BA29| JSR ROUTINE_80BA81
|80BA2C| LDX.w $7E2751
|80BA2F| LDA.w $7E23E1,X
|80BA32| STA.w $7E2000
|80BA35| LDY.w $1416
|80BA38| LDA.b #$00
|80BA3A| STA.w $7E2120,Y
|80BA3D| LDY.w $7E2000
|80BA40| LDA.b #$07
|80BA42| STA.w $7E2120,Y
|80BA45| LDA.w $7E23E9,X
|80BA48| PHA
|80BA49| LSR A
|80BA4A| LSR A
|80BA4B| LSR A
|80BA4C| LSR A
|80BA4D| AND.b #$0F
|80BA4F| TAX
|80BA50| PLA
|80BA51| AND.b #$0F
|80BA53| LDY.w $7E2000
|80BA56| JSR ROUTINE_80BD69
|80BA59| LDY.w $7E2000

CODE_80BA5C:
|80BA5C| LDA.w $7E2130,Y
|80BA5F| BNE CODE_80BA7A

|80BA61| LDA.w $7E2000
|80BA64| CLC
|80BA65| ADC.b #$10
|80BA67| STA.w $7E2000
|80BA6A| LDY.w $7E2000
|80BA6D| LDA.w $7E2110,Y
|80BA70| STA.w $7E2120,Y
|80BA73| LDA.b #$00
|80BA75| STA.w $7E2110,Y
|80BA78| BRA CODE_80BA5C

CODE_80BA7A:
|80BA7A| JSR ROUTINE_80BC79
|80BA7D| JSR ROUTINE_80BE70
|80BA80| RTS

;===================================================================================================

ROUTINE_80BA81:
|80BA81| CMP.b #$01
|80BA83| BEQ CODE_80BA9D

|80BA85| LDA.w $7E27DE
|80BA88| CMP.b #$01
|80BA8A| BNE CODE_80BAB5

|80BA8C| LDA.b #$02
|80BA8E| STA.w $7E2321
|80BA91| LDA.b #$FF
|80BA93| STA.w $7E2322
|80BA96| LDA.b #$01
|80BA98| STA.w $7E2320
|80BA9B| BRA CODE_80BAD5

CODE_80BA9D:
|80BA9D| LDA.w $7E27DE
|80BAA0| CMP.b #$02
|80BAA2| BNE CODE_80BAB5

|80BAA4| LDA.b #$01
|80BAA6| STA.w $7E2321
|80BAA9| LDA.b #$FF
|80BAAB| STA.w $7E2322
|80BAAE| LDA.b #$01
|80BAB0| STA.w $7E2320
|80BAB3| BRA CODE_80BAD5

CODE_80BAB5:
|80BAB5| LDA.w $7E27ED
|80BAB8| BEQ CODE_80BACB

|80BABA| LDA.b #$00
|80BABC| STA.w $7E2321
|80BABF| LDA.b #$FF
|80BAC1| STA.w $7E2322
|80BAC4| LDA.b #$01
|80BAC6| STA.w $7E2320
|80BAC9| BRA CODE_80BAD5

CODE_80BACB:
|80BACB| LDA.b #$00
|80BACD| STA.w $7E2320
|80BAD0| LDA.b #$FF
|80BAD2| STA.w $7E2321

CODE_80BAD5:
|80BAD5| JSR ROUTINE_80BD2E
|80BAD8| LDA.w $1416
|80BADB| STA.w $7E2000
|80BADE| LDA.b #$01
|80BAE0| STA.w $7E27EF
|80BAE3| RTS

;===================================================================================================

ROUTINE_80BAE4:
|80BAE4| DEC.w $7E2751
|80BAE7| BMI CODE_80BB2D

|80BAE9| STA.w $7E2001
|80BAEC| PHX
|80BAED| PHY
|80BAEE| LDA.w $7E2751
|80BAF1| ASL A
|80BAF2| ASL A
|80BAF3| ASL A
|80BAF4| ASL A
|80BAF5| TAY
|80BAF6| LDX.b #$00

.next
|80BAF8| LDA.w $7E2321,X
|80BAFB| CMP.b #$FF
|80BAFD| BEQ CODE_80BB06

|80BAFF| STA.w $7E2361,Y
|80BB02| INX
|80BB03| INY
|80BB04| BRA .next

CODE_80BB06:
|80BB06| LDA.w $7E27E7
|80BB09| CMP.b #$04
|80BB0B| BEQ CODE_80BB2F

|80BB0D| CMP.b #$09
|80BB0F| BEQ CODE_80BB2F

|80BB11| CMP.b #$0E
|80BB13| BEQ CODE_80BB2F

|80BB15| CMP.b #$13
|80BB17| BEQ CODE_80BB2F

|80BB19| LDA.b #$00
|80BB1B| STA.w $7E2361,Y
|80BB1E| LDA.w $7E2001
|80BB21| STA.w $7E2362,Y
|80BB24| LDA.b #$FF
|80BB26| STA.w $7E2363,Y
|80BB29| PLY
|80BB2A| PLX
|80BB2B| CLC
|80BB2C| RTS

CODE_80BB2D:
|80BB2D| SEC
|80BB2E| RTS

CODE_80BB2F:
|80BB2F| LDA.w $7E2001
|80BB32| STA.w $7E2361,Y
|80BB35| LDA.b #$FF
|80BB37| STA.w $7E2362,Y
|80BB3A| PLY
|80BB3B| PLX
|80BB3C| CLC
|80BB3D| RTS

;===================================================================================================

ROUTINE_80BB3E:
|80BB3E| DEC.w $7E2752
|80BB41| BMI CODE_80BB6F

|80BB43| STA.w $7E2001
|80BB46| PHX
|80BB47| PHY
|80BB48| LDA.w $7E2752
|80BB4B| ASL A
|80BB4C| ASL A
|80BB4D| ASL A
|80BB4E| ASL A
|80BB4F| TAY
|80BB50| LDX.b #$00

.next
|80BB52| LDA.w $7E2321,X
|80BB55| CMP.b #$FF
|80BB57| BEQ CODE_80BB60

|80BB59| STA.w $7E23F1,Y
|80BB5C| INX
|80BB5D| INY
|80BB5E| BRA .next

CODE_80BB60:
|80BB60| LDA.w $7E2001
|80BB63| STA.w $7E23F1,Y
|80BB66| LDA.b #$FF
|80BB68| STA.w $7E23F2,Y
|80BB6B| PLY
|80BB6C| PLX
|80BB6D| CLC
|80BB6E| RTS

CODE_80BB6F:
|80BB6F| SEC
|80BB70| RTS

;===================================================================================================

ROUTINE_80BB71:
|80BB71| LDY.w $7E2000
|80BB74| CPX.b #$01
|80BB76| BNE CODE_80BB9A

|80BB78| LDA.w $7E2121,Y
|80BB7B| BNE CODE_80BB84

|80BB7D| LDA.w $0810,Y
|80BB80| BEQ CODE_80BBBE

|80BB82| BNE CODE_80BBBC

CODE_80BB84:
|80BB84| LDA.w $7E2121,Y
|80BB87| BEQ CODE_80BBBE

|80BB89| CMP.b #$FF
|80BB8B| BEQ CODE_80BBBC

|80BB8D| LDA.w $0810,Y
|80BB90| BNE CODE_80BBBC

|80BB92| INX
|80BB93| TYA
|80BB94| SEC
|80BB95| SBC.b #$10
|80BB97| TAY
|80BB98| BRA CODE_80BB84

CODE_80BB9A:
|80BB9A| LDA.w $7E211F,Y
|80BB9D| BNE CODE_80BBA6

|80BB9F| LDA.w $0810,Y
|80BBA2| BEQ CODE_80BBBE

|80BBA4| BNE CODE_80BBBC

CODE_80BBA6:
|80BBA6| LDA.w $7E211F,Y
|80BBA9| BEQ CODE_80BBBE

|80BBAB| CMP.b #$FF
|80BBAD| BEQ CODE_80BBBC

|80BBAF| LDA.w $0810,Y
|80BBB2| BNE CODE_80BBBC

|80BBB4| INX
|80BBB5| TYA
|80BBB6| SEC
|80BBB7| SBC.b #$10
|80BBB9| TAY
|80BBBA| BRA CODE_80BBA6

CODE_80BBBC:
|80BBBC| CLC
|80BBBD| RTS

CODE_80BBBE:
|80BBBE| SEC
|80BBBF| RTS

;===================================================================================================

ROUTINE_80BBC0:
|80BBC0| LDY.w $7E2000
|80BBC3| CPX.b #$01
|80BBC5| BNE CODE_80BBD7

|80BBC7| LDA.w $7E2121,Y
|80BBCA| BEQ CODE_80BBD0

|80BBCC| CMP.b #$FF
|80BBCE| BEQ CODE_80BBE7

CODE_80BBD0:
|80BBD0| LDA.w $0810,Y
|80BBD3| BNE CODE_80BBE7

|80BBD5| BEQ CODE_80BBE9

CODE_80BBD7:
|80BBD7| LDA.w $7E211F,Y
|80BBDA| BEQ CODE_80BBE0

|80BBDC| CMP.b #$FF
|80BBDE| BEQ CODE_80BBE7

CODE_80BBE0:
|80BBE0| LDA.w $0810,Y
|80BBE3| BNE CODE_80BBE7

|80BBE5| BEQ CODE_80BBE9

CODE_80BBE7:
|80BBE7| CLC
|80BBE8| RTS

CODE_80BBE9:
|80BBE9| SEC
|80BBEA| RTS

;===================================================================================================

ROUTINE_80BBEB:
|80BBEB| BRA ROUTINE_80BBC0

;===================================================================================================

ROUTINE_80BBED:
|80BBED| CPX.b #$01
|80BBEF| BNE CODE_80BC35

|80BBF1| TYA
|80BBF2| TAX
|80BBF3| LDA.w $7E2110,Y
|80BBF6| BEQ CODE_80BC33

|80BBF8| CMP.b #$FF
|80BBFA| BEQ CODE_80BC31

|80BBFC| LDA.w $7E2121,Y
|80BBFF| BEQ CODE_80BC17

|80BC01| LDA.w $7E2111,Y
|80BC04| BNE CODE_80BC0D

|80BC06| TXA
|80BC07| SEC
|80BC08| SBC.b #$10
|80BC0A| TAX
|80BC0B| BRA CODE_80BC17

CODE_80BC0D:
|80BC0D| LDA.w $7E2101,Y
|80BC10| BNE CODE_80BC31

|80BC12| TXA
|80BC13| SEC
|80BC14| SBC.b #$20
|80BC16| TAX

CODE_80BC17:
|80BC17| LDA.w $7E2110,Y
|80BC1A| BEQ CODE_80BC33

|80BC1C| CMP.b #$FF
|80BC1E| BEQ CODE_80BC33

|80BC20| LDA.w $7E2121,X
|80BC23| BNE CODE_80BC31

|80BC25| TYA
|80BC26| SEC
|80BC27| SBC.b #$10
|80BC29| TAY
|80BC2A| TXA
|80BC2B| SEC
|80BC2C| SBC.b #$10
|80BC2E| TAX
|80BC2F| BRA CODE_80BC17

CODE_80BC31:
|80BC31| CLC
|80BC32| RTS

CODE_80BC33:
|80BC33| SEC
|80BC34| RTS

CODE_80BC35:
|80BC35| TYA
|80BC36| TAX
|80BC37| LDA.w $7E2110,Y
|80BC3A| BEQ CODE_80BC77

|80BC3C| CMP.b #$FF
|80BC3E| BEQ CODE_80BC75

|80BC40| LDA.w $7E211F,Y
|80BC43| BEQ CODE_80BC5B

|80BC45| LDA.w $7E210F,Y
|80BC48| BNE CODE_80BC51

|80BC4A| TXA
|80BC4B| SEC
|80BC4C| SBC.b #$10
|80BC4E| TAX
|80BC4F| BRA CODE_80BC5B

CODE_80BC51:
|80BC51| LDA.w $7E20FF,Y
|80BC54| BNE CODE_80BC75

|80BC56| TXA
|80BC57| SEC
|80BC58| SBC.b #$20
|80BC5A| TAX

CODE_80BC5B:
|80BC5B| LDA.w $7E2110,Y
|80BC5E| BEQ CODE_80BC77

|80BC60| CMP.b #$FF
|80BC62| BEQ CODE_80BC77

|80BC64| LDA.w $7E211F,X
|80BC67| BNE CODE_80BC75

|80BC69| TYA
|80BC6A| SEC
|80BC6B| SBC.b #$10
|80BC6D| TAY
|80BC6E| TXA
|80BC6F| SEC
|80BC70| SBC.b #$10
|80BC72| TAX
|80BC73| BRA CODE_80BC5B

CODE_80BC75:
|80BC75| CLC
|80BC76| RTS

CODE_80BC77:
|80BC77| SEC
|80BC78| RTS

;===================================================================================================

ROUTINE_80BC79:
|80BC79| LDY.b #$0F

CODE_80BC7B:
|80BC7B| PHY
|80BC7C| LDA.w $0AE2,Y
|80BC7F| CMP.b #$81
|80BC81| BEQ CODE_80BC88

CODE_80BC83:
|80BC83| PLY
|80BC84| DEY
|80BC85| BPL CODE_80BC7B

|80BC87| RTS

CODE_80BC88:
|80BC88| LDA.w $7E0AF2,Y
|80BC8B| TAX
|80BC8C| LDA.l UNREACH_80CCCD,X
|80BC90| ORA.w $7E0B02,Y
|80BC93| TAX
|80BC94| LDA.b #$00
|80BC96| STA.w $7E2120,X
|80BC99| BEQ CODE_80BC83

ROUTINE_80BC9B:
|80BC9B| LDA.b #$00
|80BC9D| STA.w $7E2331
|80BCA0| STA.w $7E2332
|80BCA3| STA.w $7E2333
|80BCA6| STA.w $7E2334
|80BCA9| STA.w $7E2335
|80BCAC| STA.w $7E2336
|80BCAF| STA.w $7E2337
|80BCB2| STA.w $7E2338
|80BCB5| STA.w $7E2339
|80BCB8| STA.w $7E233A
|80BCBB| STA.w $7E233B
|80BCBE| STA.w $7E233C
|80BCC1| STA.w $7E233D
|80BCC4| STA.w $7E233E
|80BCC7| STA.w $7E233F
|80BCCA| STA.w $7E2340
|80BCCD| STA.w $7E2341
|80BCD0| STA.w $7E2342
|80BCD3| STA.w $7E2343
|80BCD6| STA.w $7E2344
|80BCD9| STA.w $7E2345
|80BCDC| STA.w $7E2346
|80BCDF| STA.w $7E2347
|80BCE2| STA.w $7E2348
|80BCE5| STA.w $7E2349
|80BCE8| STA.w $7E234A
|80BCEB| STA.w $7E234B
|80BCEE| STA.w $7E234C
|80BCF1| STA.w $7E234D
|80BCF4| STA.w $7E234E
|80BCF7| STA.w $7E234F
|80BCFA| STA.w $7E2350
|80BCFD| STA.w $7E2351
|80BD00| STA.w $7E2352
|80BD03| STA.w $7E2353
|80BD06| STA.w $7E2354
|80BD09| STA.w $7E2355
|80BD0C| STA.w $7E2356
|80BD0F| STA.w $7E2357
|80BD12| STA.w $7E2358
|80BD15| STA.w $7E2359
|80BD18| STA.w $7E235A
|80BD1B| STA.w $7E235B
|80BD1E| STA.w $7E235C
|80BD21| STA.w $7E235D
|80BD24| STA.w $7E235E
|80BD27| STA.w $7E235F
|80BD2A| STA.w $7E2360
|80BD2D| RTS

;===================================================================================================

ROUTINE_80BD2E:
|80BD2E| PHX
|80BD2F| PHY
|80BD30| LDA.b #$00
|80BD32| TAY
|80BD33| TAX

.next
|80BD34| LDA.l DATA8_80BD51,X
|80BD38| CMP.b #$FF
|80BD3A| BEQ CODE_80BD4E

|80BD3C| PHX
|80BD3D| TAX
|80BD3E| LDY.b #$06

CODE_80BD40:
|80BD40| LDA.w $7E0820,X
|80BD43| STA.w $7E2120,X
|80BD46| INX
|80BD47| DEY
|80BD48| BNE CODE_80BD40

|80BD4A| PLX
|80BD4B| INX
|80BD4C| BRA .next

CODE_80BD4E:
|80BD4E| PLY
|80BD4F| PLX
|80BD50| RTS

DATA8_80BD51:
|80BD51| db $29,$39,$49,$59,$69,$79,$89,$99
|80BD59| db $A9,$B9,$C9,$FF

;===================================================================================================

ROUTINE_80BD5D:
|80BD5D| LDX.b #$F0

CODE_80BD5F:
|80BD5F| LDA.w $7E081F,X
|80BD62| STA.w $7E211F,X
|80BD65| DEX
|80BD66| BNE CODE_80BD5F

|80BD68| RTS

;===================================================================================================

ROUTINE_80BD69:
|80BD69| CMP.b #$00
|80BD6B| BNE CODE_80BDCC

|80BD6D| CPX.b #$01
|80BD6F| BNE CODE_80BD9E

|80BD71| LDA.w $7E2121,Y
|80BD74| BNE CODE_80BD83

|80BD76| LDA.w $0831,Y
|80BD79| STA.w $7E2110,Y
|80BD7C| LDA.b #$00
|80BD7E| STA.w $7E2131,Y
|80BD81| BRA CODE_80BDCB

CODE_80BD83:
|80BD83| LDA.w $7E2121,Y
|80BD86| BEQ CODE_80BDCB

|80BD88| CMP.b #$FF
|80BD8A| BEQ CODE_80BDCB

|80BD8C| LDA.w $7E2121,Y
|80BD8F| STA.w $7E2110,Y
|80BD92| LDA.b #$00
|80BD94| STA.w $7E2121,Y
|80BD97| TYA
|80BD98| SEC
|80BD99| SBC.b #$10
|80BD9B| TAY
|80BD9C| BRA CODE_80BD83

CODE_80BD9E:
|80BD9E| LDA.w $7E211F,Y
|80BDA1| BNE CODE_80BDB0

|80BDA3| LDA.w $082F,Y
|80BDA6| STA.w $7E2110,Y
|80BDA9| LDA.b #$00
|80BDAB| STA.w $7E212F,Y
|80BDAE| BRA CODE_80BDCB

CODE_80BDB0:
|80BDB0| LDA.w $7E211F,Y
|80BDB3| BEQ CODE_80BDCB

|80BDB5| CMP.b #$FF
|80BDB7| BEQ CODE_80BDCB

|80BDB9| LDA.w $7E211F,Y
|80BDBC| STA.w $7E2110,Y
|80BDBF| LDA.b #$00
|80BDC1| STA.w $7E211F,Y
|80BDC4| TYA
|80BDC5| SEC
|80BDC6| SBC.b #$10
|80BDC8| TAY
|80BDC9| BRA CODE_80BDB0

CODE_80BDCB:
|80BDCB| RTS

CODE_80BDCC:
|80BDCC| CMP.b #$01
|80BDCE| BNE CODE_80BE08

|80BDD0| CPX.b #$01
|80BDD2| BNE CODE_80BDEE

|80BDD4| LDA.w $7E2121,Y
|80BDD7| BNE CODE_80BDE5

|80BDD9| LDA.w $0831,Y
|80BDDC| STA.w $7E2110,Y
|80BDDF| LDA.b #$00
|80BDE1| STA.w $7E2131,Y
|80BDE4| RTS

CODE_80BDE5:
|80BDE5| STA.w $7E2110,Y
|80BDE8| LDA.b #$00
|80BDEA| STA.w $7E2121,Y
|80BDED| RTS

CODE_80BDEE:
|80BDEE| LDA.w $7E211F,Y
|80BDF1| BNE CODE_80BDFF

|80BDF3| LDA.w $082F,Y
|80BDF6| STA.w $7E2110,Y
|80BDF9| LDA.b #$00
|80BDFB| STA.w $7E212F,Y
|80BDFE| RTS

CODE_80BDFF:
|80BDFF| STA.w $7E2110,Y
|80BE02| LDA.b #$00
|80BE04| STA.w $7E211F,Y
|80BE07| RTS

CODE_80BE08:
|80BE08| CMP.b #$02
|80BE0A| BNE CODE_80BE66

|80BE0C| CPX.b #$01
|80BE0E| BNE CODE_80BE3B

|80BE10| TYA
|80BE11| TAX

CODE_80BE12:
|80BE12| LDA.w $0810,Y
|80BE15| BEQ CODE_80BE23

|80BE17| LDA.w $0821,X
|80BE1A| BEQ CODE_80BE24

|80BE1C| TXA
|80BE1D| SEC
|80BE1E| SBC.b #$10
|80BE20| TAX
|80BE21| BRA CODE_80BE12

CODE_80BE23:
|80BE23| RTS

CODE_80BE24:
|80BE24| LDA.w $0810,Y
|80BE27| STA.w $7E2121,X
|80BE2A| LDA.b #$00
|80BE2C| STA.w $7E2110,Y
|80BE2F| TXA
|80BE30| SEC
|80BE31| SBC.b #$10
|80BE33| TAX
|80BE34| TYA
|80BE35| SEC
|80BE36| SBC.b #$10
|80BE38| TAY
|80BE39| BRA CODE_80BE12

CODE_80BE3B:
|80BE3B| TYA
|80BE3C| TAX

CODE_80BE3D:
|80BE3D| LDA.w $0810,Y
|80BE40| BEQ CODE_80BE65

|80BE42| LDA.w $081F,X
|80BE45| BEQ CODE_80BE4E

|80BE47| TXA
|80BE48| SEC
|80BE49| SBC.b #$10
|80BE4B| TAX
|80BE4C| BRA CODE_80BE3D

CODE_80BE4E:
|80BE4E| LDA.w $0810,Y
|80BE51| STA.w $7E211F,X
|80BE54| LDA.b #$00
|80BE56| STA.w $7E2110,Y
|80BE59| TXA
|80BE5A| SEC
|80BE5B| SBC.b #$10
|80BE5D| TAX
|80BE5E| TYA
|80BE5F| SEC
|80BE60| SBC.b #$10
|80BE62| TAY
|80BE63| BRA CODE_80BE3D

CODE_80BE65:
|80BE65| RTS

CODE_80BE66:
|80BE66| CMP.b #$03
|80BE68| BNE CODE_80BE6F

|80BE6A| LDA.b #$00
|80BE6C| STA.w $7E2120,Y

CODE_80BE6F:
|80BE6F| RTS

;===================================================================================================

ROUTINE_80BE70:
|80BE70| LDY.b #$C9
|80BE72| STY.w $7E2001

CODE_80BE75:
|80BE75| LDX.b #$00
|80BE77| LDY.w $7E2001

CODE_80BE7A:
|80BE7A| LDA.w $7E2120,Y
|80BE7D| BEQ CODE_80BE94

|80BE7F| CMP.b #$FF
|80BE81| BEQ CODE_80BE9B

|80BE83| LDA.w $7E2130,Y
|80BE86| BNE CODE_80BE94

|80BE88| LDA.w $7E2120,Y
|80BE8B| STA.w $7E2130,Y
|80BE8E| LDA.b #$00
|80BE90| STA.w $7E2120,Y
|80BE93| INX

CODE_80BE94:
|80BE94| TYA
|80BE95| SEC
|80BE96| SBC.b #$10
|80BE98| TAY
|80BE99| BNE CODE_80BE7A

CODE_80BE9B:
|80BE9B| TXA
|80BE9C| BNE CODE_80BE75

|80BE9E| INC.w $7E2001
|80BEA1| LDY.w $7E2001
|80BEA4| LDA.w $7E2120,Y
|80BEA7| CMP.b #$FF
|80BEA9| BNE CODE_80BE75

|80BEAB| RTS

;===================================================================================================

ROUTINE_80BEAC:
|80BEAC| JSR ROUTINE_80BC9B
|80BEAF| LDY.b #$D9
|80BEB1| STY.w $7E2001

CODE_80BEB4:
|80BEB4| LDA.b #$00
|80BEB6| STA.w $7E2004
|80BEB9| LDX.b #$00

CODE_80BEBB:
|80BEBB| TYA
|80BEBC| SEC
|80BEBD| SBC.b #$10
|80BEBF| TAY

CODE_80BEC0:
|80BEC0| LDA.w $7E2120,Y
|80BEC3| BEQ CODE_80BEBB

|80BEC5| CMP.b #$FF
|80BEC7| BEQ CODE_80BF1C

|80BEC9| AND.b #$07
|80BECB| STA.w $7E2002
|80BECE| LDA.w $7E2110,Y
|80BED1| AND.b #$07
|80BED3| CMP.w $7E2002
|80BED6| BNE CODE_80BEBB

|80BED8| LDA.w $7E2120,Y
|80BEDB| BIT.b #$10
|80BEDD| BEQ CODE_80BEBB

|80BEDF| BIT.b #$80
|80BEE1| BNE CODE_80BEE6

|80BEE3| INC.w $7E2004

CODE_80BEE6:
|80BEE6| AND.b #$07
|80BEE8| STA.w $7E2002
|80BEEB| INX

CODE_80BEEC:
|80BEEC| TYA
|80BEED| SEC
|80BEEE| SBC.b #$10
|80BEF0| TAY
|80BEF1| LDA.w $7E2120,Y
|80BEF4| BEQ CODE_80BF10

|80BEF6| BIT.b #$10
|80BEF8| BEQ CODE_80BF10

|80BEFA| CMP.b #$FF
|80BEFC| BEQ CODE_80BF1C

|80BEFE| AND.b #$07
|80BF00| CMP.w $7E2002
|80BF03| BNE CODE_80BF10

|80BF05| LDA.w $7E2120,Y
|80BF08| BMI CODE_80BF0D

|80BF0A| INC.w $7E2004

CODE_80BF0D:
|80BF0D| INX
|80BF0E| BRA CODE_80BEEC

CODE_80BF10:
|80BF10| JSR ROUTINE_80C0C6
|80BF13| LDA.b #$00
|80BF15| STA.w $7E2004
|80BF18| LDX.b #$00
|80BF1A| BRA CODE_80BEC0

CODE_80BF1C:
|80BF1C| JSR ROUTINE_80C0C6
|80BF1F| INC.w $7E2001
|80BF22| LDY.w $7E2001
|80BF25| LDA.w $7E2110,Y
|80BF28| CMP.b #$FF
|80BF2A| BEQ CODE_80BF2F

|80BF2C| JMP.w CODE_80BEB4

CODE_80BF2F:
|80BF2F| LDY.b #$C8
|80BF31| STY.w $7E2001

CODE_80BF34:
|80BF34| LDA.b #$00
|80BF36| STA.w $7E2004
|80BF39| LDX.b #$00

CODE_80BF3B:
|80BF3B| INY

CODE_80BF3C:
|80BF3C| LDA.w $7E2120,Y
|80BF3F| BEQ CODE_80BF3B

|80BF41| CMP.b #$FF
|80BF43| BEQ CODE_80BF94

|80BF45| AND.b #$07
|80BF47| STA.w $7E2002
|80BF4A| LDA.w $7E2121,Y
|80BF4D| AND.b #$07
|80BF4F| CMP.w $7E2002
|80BF52| BNE CODE_80BF3B

|80BF54| LDA.w $7E2120,Y
|80BF57| BIT.b #$10
|80BF59| BEQ CODE_80BF3B

|80BF5B| BIT.b #$80
|80BF5D| BNE CODE_80BF62

|80BF5F| INC.w $7E2004

CODE_80BF62:
|80BF62| AND.b #$07
|80BF64| STA.w $7E2002
|80BF67| INX

CODE_80BF68:
|80BF68| INY
|80BF69| LDA.w $7E2120,Y
|80BF6C| BEQ CODE_80BF88

|80BF6E| BIT.b #$10
|80BF70| BEQ CODE_80BF88

|80BF72| CMP.b #$FF
|80BF74| BEQ CODE_80BF94

|80BF76| AND.b #$07
|80BF78| CMP.w $7E2002
|80BF7B| BNE CODE_80BF88

|80BF7D| LDA.w $7E2120,Y
|80BF80| BMI CODE_80BF85

|80BF82| INC.w $7E2004

CODE_80BF85:
|80BF85| INX
|80BF86| BRA CODE_80BF68

CODE_80BF88:
|80BF88| JSR ROUTINE_80C161
|80BF8B| LDA.b #$00
|80BF8D| STA.w $7E2004
|80BF90| LDX.b #$00
|80BF92| BRA CODE_80BF3C

CODE_80BF94:
|80BF94| JSR ROUTINE_80C161
|80BF97| LDA.w $7E2001
|80BF9A| SEC
|80BF9B| SBC.b #$10
|80BF9D| STA.w $7E2001
|80BFA0| LDY.w $7E2001
|80BFA3| LDA.w $7E2121,Y
|80BFA6| CMP.b #$FF
|80BFA8| BEQ CODE_80BFAD

|80BFAA| JMP.w CODE_80BF34

CODE_80BFAD:
|80BFAD| LDY.b #$00
|80BFAF| STY.w $7E2005
|80BFB2| LDY.b #$DF
|80BFB4| STY.w $7E2001

CODE_80BFB7:
|80BFB7| LDA.b #$00
|80BFB9| STA.w $7E2004
|80BFBC| LDX.b #$00

CODE_80BFBE:
|80BFBE| TYA
|80BFBF| SEC
|80BFC0| SBC.b #$11
|80BFC2| TAY

CODE_80BFC3:
|80BFC3| LDA.w $7E2120,Y
|80BFC6| BEQ CODE_80BFBE

|80BFC8| CMP.b #$FF
|80BFCA| BEQ CODE_80C01F

|80BFCC| AND.b #$07
|80BFCE| STA.w $7E2002
|80BFD1| LDA.w $7E210F,Y
|80BFD4| AND.b #$07
|80BFD6| CMP.w $7E2002
|80BFD9| BNE CODE_80BFBE

|80BFDB| LDA.w $7E2120,Y
|80BFDE| BIT.b #$10
|80BFE0| BEQ CODE_80BFBE

|80BFE2| BIT.b #$80
|80BFE4| BNE CODE_80BFE9

|80BFE6| INC.w $7E2004

CODE_80BFE9:
|80BFE9| AND.b #$07
|80BFEB| STA.w $7E2002
|80BFEE| INX

CODE_80BFEF:
|80BFEF| TYA
|80BFF0| SEC
|80BFF1| SBC.b #$11
|80BFF3| TAY
|80BFF4| LDA.w $7E2120,Y
|80BFF7| BEQ CODE_80C013

|80BFF9| BIT.b #$10
|80BFFB| BEQ CODE_80C013

|80BFFD| CMP.b #$FF
|80BFFF| BEQ CODE_80C01F

|80C001| AND.b #$07
|80C003| CMP.w $7E2002
|80C006| BNE CODE_80C013

|80C008| LDA.w $7E2120,Y
|80C00B| BMI CODE_80C010

|80C00D| INC.w $7E2004

CODE_80C010:
|80C010| INX
|80C011| BRA CODE_80BFEF

CODE_80C013:
|80C013| JSR ROUTINE_80C201
|80C016| LDA.b #$00
|80C018| STA.w $7E2004
|80C01B| LDX.b #$00
|80C01D| BRA CODE_80BFC3

CODE_80C01F:
|80C01F| JSR ROUTINE_80C201
|80C022| INC.w $7E2005
|80C025| LDX.w $7E2005
|80C028| LDA.l UNREACH_80CCA3,X
|80C02C| CMP.b #$FF
|80C02E| BEQ CODE_80C039

|80C030| STA.w $7E2001
|80C033| LDY.w $7E2001
|80C036| JMP.w CODE_80BFB7

CODE_80C039:
|80C039| LDY.b #$00
|80C03B| STY.w $7E2005
|80C03E| LDY.b #$D8
|80C040| STY.w $7E2001

CODE_80C043:
|80C043| LDA.b #$00
|80C045| STA.w $7E2004
|80C048| LDX.b #$00

CODE_80C04A:
|80C04A| TYA
|80C04B| SEC
|80C04C| SBC.b #$0F
|80C04E| TAY

CODE_80C04F:
|80C04F| LDA.w $7E2120,Y
|80C052| BEQ CODE_80C04A

|80C054| CMP.b #$FF
|80C056| BEQ CODE_80C0AB

|80C058| AND.b #$07
|80C05A| STA.w $7E2002
|80C05D| LDA.w $7E2111,Y
|80C060| AND.b #$07
|80C062| CMP.w $7E2002
|80C065| BNE CODE_80C04A

|80C067| LDA.w $7E2120,Y
|80C06A| BIT.b #$10
|80C06C| BEQ CODE_80C04A

|80C06E| BIT.b #$80
|80C070| BNE CODE_80C075

|80C072| INC.w $7E2004

CODE_80C075:
|80C075| AND.b #$07
|80C077| STA.w $7E2002
|80C07A| INX

CODE_80C07B:
|80C07B| TYA
|80C07C| SEC
|80C07D| SBC.b #$0F
|80C07F| TAY
|80C080| LDA.w $7E2120,Y
|80C083| BEQ CODE_80C09F

|80C085| BIT.b #$10
|80C087| BEQ CODE_80C09F

|80C089| CMP.b #$FF
|80C08B| BEQ CODE_80C0AB

|80C08D| AND.b #$07
|80C08F| CMP.w $7E2002
|80C092| BNE CODE_80C09F

|80C094| LDA.w $7E2120,Y
|80C097| BMI CODE_80C09C

|80C099| INC.w $7E2004

CODE_80C09C:
|80C09C| INX
|80C09D| BRA CODE_80C07B

CODE_80C09F:
|80C09F| JSR ROUTINE_80C2A1
|80C0A2| LDA.b #$00
|80C0A4| STA.w $7E2004
|80C0A7| LDX.b #$00
|80C0A9| BRA CODE_80C04F

CODE_80C0AB:
|80C0AB| JSR ROUTINE_80C2A1
|80C0AE| INC.w $7E2005
|80C0B1| LDX.w $7E2005
|80C0B4| LDA.l UNREACH_80CCB0,X
|80C0B8| CMP.b #$FF
|80C0BA| BEQ CODE_80C0C5

|80C0BC| STA.w $7E2001
|80C0BF| LDY.w $7E2001
|80C0C2| JMP.w CODE_80C043

CODE_80C0C5:
|80C0C5| RTS

;===================================================================================================

ROUTINE_80C0C6:
|80C0C6| STX.w $7E2003
|80C0C9| CPX.w $7E27F6
|80C0CC| BCC CODE_80C0F5

|80C0CE| LDA.w $7E2004
|80C0D1| BEQ CODE_80C0F5

|80C0D3| LDA.l UNREACH_80C341,X
|80C0D7| CLC
|80C0D8| ADC.w $7E2003
|80C0DB| STA.w $7E2006
|80C0DE| LDX.w $7E2002
|80C0E1| LDA.w $7E2006
|80C0E4| CLC
|80C0E5| ADC.w $7E2331,X
|80C0E8| STA.w $7E2331,X
|80C0EB| LDA.w $7E2339,X
|80C0EE| CLC
|80C0EF| ADC.w $7E2004
|80C0F2| STA.w $7E2339,X

CODE_80C0F5:
|80C0F5| LDA.w $7E27FC
|80C0F8| BEQ CODE_80C129

|80C0FA| LDX.w $7E2003
|80C0FD| CPX.w $7E27FB
|80C100| BCC CODE_80C129

|80C102| LDA.w $7E2004
|80C105| BEQ CODE_80C129

|80C107| LDA.l UNREACH_80C341,X
|80C10B| CLC
|80C10C| ADC.w $7E2003
|80C10F| STA.w $7E2006
|80C112| LDX.w $7E2002
|80C115| LDA.w $7E2006
|80C118| CLC
|80C119| ADC.w $7E2341,X
|80C11C| STA.w $7E2341,X
|80C11F| LDA.w $7E2349,X
|80C122| CLC
|80C123| ADC.w $7E2004
|80C126| STA.w $7E2349,X

CODE_80C129:
|80C129| LDA.w $7E2801
|80C12C| BEQ CODE_80C15D

|80C12E| LDX.w $7E2003
|80C131| CPX.w $7E2800
|80C134| BCC CODE_80C15D

|80C136| LDA.w $7E2004
|80C139| BEQ CODE_80C15D

|80C13B| LDA.l UNREACH_80C341,X
|80C13F| CLC
|80C140| ADC.w $7E2003
|80C143| STA.w $7E2006
|80C146| LDX.w $7E2002
|80C149| LDA.w $7E2006
|80C14C| CLC
|80C14D| ADC.w $7E2351,X
|80C150| STA.w $7E2351,X
|80C153| LDA.w $7E2359,X
|80C156| CLC
|80C157| ADC.w $7E2004
|80C15A| STA.w $7E2359,X

CODE_80C15D:
|80C15D| LDX.w $7E2003
|80C160| RTS

;===================================================================================================

ROUTINE_80C161:
|80C161| STX.w $7E2003
|80C164| CPX.w $7E27F6
|80C167| BCC CODE_80C195

|80C169| LDA.w $7E2004
|80C16C| BEQ CODE_80C195

|80C16E| LDA.w $7E2004
|80C171| BEQ CODE_80C195

|80C173| LDA.l UNREACH_80C34D,X
|80C177| CLC
|80C178| ADC.w $7E2003
|80C17B| STA.w $7E2006
|80C17E| LDX.w $7E2002
|80C181| LDA.w $7E2006
|80C184| CLC
|80C185| ADC.w $7E2331,X
|80C188| STA.w $7E2331,X
|80C18B| LDA.w $7E2339,X
|80C18E| CLC
|80C18F| ADC.w $7E2004
|80C192| STA.w $7E2339,X

CODE_80C195:
|80C195| LDA.w $7E27FD
|80C198| BEQ CODE_80C1C9

|80C19A| LDX.w $7E2003
|80C19D| CPX.w $7E27FB
|80C1A0| BCC CODE_80C1C9

|80C1A2| LDA.w $7E2004
|80C1A5| BEQ CODE_80C1C9

|80C1A7| LDA.l UNREACH_80C34D,X
|80C1AB| CLC
|80C1AC| ADC.w $7E2003
|80C1AF| STA.w $7E2006
|80C1B2| LDX.w $7E2002
|80C1B5| LDA.w $7E2006
|80C1B8| CLC
|80C1B9| ADC.w $7E2341,X
|80C1BC| STA.w $7E2341,X
|80C1BF| LDA.w $7E2349,X
|80C1C2| CLC
|80C1C3| ADC.w $7E2004
|80C1C6| STA.w $7E2349,X

CODE_80C1C9:
|80C1C9| LDA.w $7E2802
|80C1CC| BEQ CODE_80C1FD

|80C1CE| LDX.w $7E2003
|80C1D1| CPX.w $7E2800
|80C1D4| BCC CODE_80C1FD

|80C1D6| LDA.w $7E2004
|80C1D9| BEQ CODE_80C1FD

|80C1DB| LDA.l UNREACH_80C34D,X
|80C1DF| CLC
|80C1E0| ADC.w $7E2003
|80C1E3| STA.w $7E2006
|80C1E6| LDX.w $7E2002
|80C1E9| LDA.w $7E2006
|80C1EC| CLC
|80C1ED| ADC.w $7E2351,X
|80C1F0| STA.w $7E2351,X
|80C1F3| LDA.w $7E2359,X
|80C1F6| CLC
|80C1F7| ADC.w $7E2004
|80C1FA| STA.w $7E2359,X

CODE_80C1FD:
|80C1FD| LDX.w $7E2003
|80C200| RTS

;===================================================================================================

ROUTINE_80C201:
|80C201| STX.w $7E2003
|80C204| CPX.w $7E27F6
|80C207| BCC CODE_80C235

|80C209| LDA.w $7E2004
|80C20C| BEQ CODE_80C235

|80C20E| LDA.w $7E2004
|80C211| BEQ CODE_80C235

|80C213| LDA.l UNREACH_80C34D,X
|80C217| CLC
|80C218| ADC.w $7E2003
|80C21B| STA.w $7E2006
|80C21E| LDX.w $7E2002
|80C221| LDA.w $7E2006
|80C224| CLC
|80C225| ADC.w $7E2331,X
|80C228| STA.w $7E2331,X
|80C22B| LDA.w $7E2339,X
|80C22E| CLC
|80C22F| ADC.w $7E2004
|80C232| STA.w $7E2339,X

CODE_80C235:
|80C235| LDA.w $7E27FE
|80C238| BEQ CODE_80C269

|80C23A| LDX.w $7E2003
|80C23D| CPX.w $7E27FB
|80C240| BCC CODE_80C269

|80C242| LDA.w $7E2004
|80C245| BEQ CODE_80C269

|80C247| LDA.l UNREACH_80C34D,X
|80C24B| CLC
|80C24C| ADC.w $7E2003
|80C24F| STA.w $7E2006
|80C252| LDX.w $7E2002
|80C255| LDA.w $7E2006
|80C258| CLC
|80C259| ADC.w $7E2341,X
|80C25C| STA.w $7E2341,X
|80C25F| LDA.w $7E2349,X
|80C262| CLC
|80C263| ADC.w $7E2004
|80C266| STA.w $7E2349,X

CODE_80C269:
|80C269| LDA.w $7E2803
|80C26C| BEQ CODE_80C29D

|80C26E| LDX.w $7E2003
|80C271| CPX.w $7E2800
|80C274| BCC CODE_80C29D

|80C276| LDA.w $7E2004
|80C279| BEQ CODE_80C29D

|80C27B| LDA.l UNREACH_80C34D,X
|80C27F| CLC
|80C280| ADC.w $7E2003
|80C283| STA.w $7E2006
|80C286| LDX.w $7E2002
|80C289| LDA.w $7E2006
|80C28C| CLC
|80C28D| ADC.w $7E2351,X
|80C290| STA.w $7E2351,X
|80C293| LDA.w $7E2359,X
|80C296| CLC
|80C297| ADC.w $7E2004
|80C29A| STA.w $7E2359,X

CODE_80C29D:
|80C29D| LDX.w $7E2003
|80C2A0| RTS

;===================================================================================================

ROUTINE_80C2A1:
|80C2A1| STX.w $7E2003
|80C2A4| CPX.w $7E27F6
|80C2A7| BCC CODE_80C2D5

|80C2A9| LDA.w $7E2004
|80C2AC| BEQ CODE_80C2D5

|80C2AE| LDA.w $7E2004
|80C2B1| BEQ CODE_80C2D5

|80C2B3| LDA.l UNREACH_80C34D,X
|80C2B7| CLC
|80C2B8| ADC.w $7E2003
|80C2BB| STA.w $7E2006
|80C2BE| LDX.w $7E2002
|80C2C1| LDA.w $7E2006
|80C2C4| CLC
|80C2C5| ADC.w $7E2331,X
|80C2C8| STA.w $7E2331,X
|80C2CB| LDA.w $7E2339,X
|80C2CE| CLC
|80C2CF| ADC.w $7E2004
|80C2D2| STA.w $7E2339,X

CODE_80C2D5:
|80C2D5| LDA.w $7E27FF
|80C2D8| BEQ CODE_80C309

|80C2DA| LDX.w $7E2003
|80C2DD| CPX.w $7E27FB
|80C2E0| BCC CODE_80C309

|80C2E2| LDA.w $7E2004
|80C2E5| BEQ CODE_80C309

|80C2E7| LDA.l UNREACH_80C34D,X
|80C2EB| CLC
|80C2EC| ADC.w $7E2003
|80C2EF| STA.w $7E2006
|80C2F2| LDX.w $7E2002
|80C2F5| LDA.w $7E2006
|80C2F8| CLC
|80C2F9| ADC.w $7E2341,X
|80C2FC| STA.w $7E2341,X
|80C2FF| LDA.w $7E2349,X
|80C302| CLC
|80C303| ADC.w $7E2004
|80C306| STA.w $7E2349,X

CODE_80C309:
|80C309| LDA.w $7E2804
|80C30C| BEQ CODE_80C33D

|80C30E| LDX.w $7E2003
|80C311| CPX.w $7E2800
|80C314| BCC CODE_80C33D

|80C316| LDA.w $7E2004
|80C319| BEQ CODE_80C33D

|80C31B| LDA.l UNREACH_80C34D,X
|80C31F| CLC
|80C320| ADC.w $7E2003
|80C323| STA.w $7E2006
|80C326| LDX.w $7E2002
|80C329| LDA.w $7E2006
|80C32C| CLC
|80C32D| ADC.w $7E2351,X
|80C330| STA.w $7E2351,X
|80C333| LDA.w $7E2359,X
|80C336| CLC
|80C337| ADC.w $7E2004
|80C33A| STA.w $7E2359,X

CODE_80C33D:
|80C33D| LDX.w $7E2003
|80C340| RTS

UNREACH_80C341:
|80C341| db $00,$00,$00,$02,$07,$0C,$11,$16
|80C349| db $1B,$20,$00,$00

UNREACH_80C34D:
|80C34D| db $00,$00,$00,$02,$07,$0C,$00

;===================================================================================================

ROUTINE_80C354:
|80C354| LDX.w $7E2002
|80C357| LDA.w $7E2006
|80C35A| CLC
|80C35B| ADC.w $7E2331,X
|80C35E| STA.w $7E2331,X
|80C361| LDA.w $7E2339,X
|80C364| CLC
|80C365| ADC.w $7E2004
|80C368| STA.w $7E2339,X
|80C36B| RTS

;===================================================================================================

ROUTINE_80C36C:
|80C36C| LDX.w $7E2002
|80C36F| LDA.w $7E2006
|80C372| CLC
|80C373| ADC.w $7E2341,X
|80C376| STA.w $7E2341,X
|80C379| LDA.w $7E2349,X
|80C37C| CLC
|80C37D| ADC.w $7E2004
|80C380| STA.w $7E2349,X
|80C383| RTS

;===================================================================================================

ROUTINE_80C384:
|80C384| LDX.w $7E2002
|80C387| LDA.w $7E2006
|80C38A| CLC
|80C38B| ADC.w $7E2351,X
|80C38E| STA.w $7E2351,X
|80C391| LDA.w $7E2359,X
|80C394| CLC
|80C395| ADC.w $7E2004
|80C398| STA.w $7E2359,X
|80C39B| RTS

;===================================================================================================

ROUTINE_80C39C:
|80C39C| PHX
|80C39D| PHY
|80C39E| LDA.b #$00
|80C3A0| TAY
|80C3A1| TAX

CODE_80C3A2:
|80C3A2| LDA.l DATA8_80BD51,X
|80C3A6| CMP.b #$FF
|80C3A8| BEQ CODE_80C3BC

|80C3AA| PHX
|80C3AB| TAX
|80C3AC| LDY.b #$06

CODE_80C3AE:
|80C3AE| LDA.w $7E2120,X
|80C3B1| STA.w $7E2220,X
|80C3B4| INX
|80C3B5| DEY
|80C3B6| BNE CODE_80C3AE

|80C3B8| PLX
|80C3B9| INX
|80C3BA| BRA CODE_80C3A2

CODE_80C3BC:
|80C3BC| PLY
|80C3BD| PLX
|80C3BE| RTS

;===================================================================================================

ROUTINE_80C3BF:
|80C3BF| LDX.b #$F0

CODE_80C3C1:
|80C3C1| LDA.w $7E211F,X
|80C3C4| STA.w $7E221F,X
|80C3C7| DEX
|80C3C8| BNE CODE_80C3C1

|80C3CA| RTS

;===================================================================================================

ROUTINE_80C3CB:
|80C3CB| CMP.b #$00
|80C3CD| BEQ CODE_80C3D1

|80C3CF| BRA CODE_80C40C

CODE_80C3D1:
|80C3D1| CPX.b #$01
|80C3D3| BNE CODE_80C3F0

CODE_80C3D5:
|80C3D5| LDA.w $7E2221,Y
|80C3D8| BEQ CODE_80C40B

|80C3DA| CMP.b #$FF
|80C3DC| BEQ CODE_80C40B

|80C3DE| LDA.w $7E2221,Y
|80C3E1| STA.w $7E2210,Y
|80C3E4| LDA.b #$00
|80C3E6| STA.w $7E2221,Y
|80C3E9| TYA
|80C3EA| SEC
|80C3EB| SBC.b #$10
|80C3ED| TAY
|80C3EE| BRA CODE_80C3D5

CODE_80C3F0:
|80C3F0| LDA.w $7E221F,Y
|80C3F3| BEQ CODE_80C40B

|80C3F5| CMP.b #$FF
|80C3F7| BEQ CODE_80C40B

|80C3F9| LDA.w $7E221F,Y
|80C3FC| STA.w $7E2210,Y
|80C3FF| LDA.b #$00
|80C401| STA.w $7E221F,Y
|80C404| TYA
|80C405| SEC
|80C406| SBC.b #$10
|80C408| TAY
|80C409| BRA CODE_80C3F0

CODE_80C40B:
|80C40B| RTS

CODE_80C40C:
|80C40C| CMP.b #$01
|80C40E| BNE CODE_80C448

|80C410| CPX.b #$01
|80C412| BNE CODE_80C42E

|80C414| LDA.w $7E2221,Y
|80C417| BNE CODE_80C425

|80C419| LDA.w $7E2231,Y
|80C41C| STA.w $7E2210,Y
|80C41F| LDA.b #$00
|80C421| STA.w $7E2231,Y
|80C424| RTS

CODE_80C425:
|80C425| STA.w $7E2210,Y
|80C428| LDA.b #$00
|80C42A| STA.w $7E2221,Y
|80C42D| RTS

CODE_80C42E:
|80C42E| LDA.w $7E221F,Y
|80C431| BNE CODE_80C43F

|80C433| LDA.w $7E212F,Y
|80C436| STA.w $7E2110,Y
|80C439| LDA.b #$00
|80C43B| STA.w $7E212F,Y
|80C43E| RTS

CODE_80C43F:
|80C43F| STA.w $7E2210,Y
|80C442| LDA.b #$00
|80C444| STA.w $7E221F,Y
|80C447| RTS

CODE_80C448:
|80C448| CMP.b #$02
|80C44A| BEQ CODE_80C44E

|80C44C| BRA CODE_80C4BA

CODE_80C44E:
|80C44E| CPX.b #$01
|80C450| BNE CODE_80C486

|80C452| TYA
|80C453| TAX

CODE_80C454:
|80C454| LDA.w $7E2110,Y
|80C457| BEQ CODE_80C469

|80C459| CMP.b #$FF
|80C45B| BEQ CODE_80C469

|80C45D| LDA.w $7E2121,X
|80C460| BEQ CODE_80C46A

|80C462| TXA
|80C463| SEC
|80C464| SBC.b #$10
|80C466| TAX
|80C467| BRA CODE_80C454

CODE_80C469:
|80C469| RTS

CODE_80C46A:
|80C46A| LDA.w $7E2221,X
|80C46D| BNE CODE_80C469

|80C46F| LDA.w $7E2210,Y
|80C472| STA.w $7E2221,X
|80C475| LDA.b #$00
|80C477| STA.w $7E2210,Y
|80C47A| TXA
|80C47B| SEC
|80C47C| SBC.b #$10
|80C47E| TAX
|80C47F| TYA
|80C480| SEC
|80C481| SBC.b #$10
|80C483| TAY
|80C484| BRA CODE_80C454

CODE_80C486:
|80C486| TYA
|80C487| TAX

CODE_80C488:
|80C488| LDA.w $7E2110,Y
|80C48B| BEQ CODE_80C4B9

|80C48D| CMP.b #$FF
|80C48F| BEQ CODE_80C4B9

|80C491| LDA.w $7E211F,X
|80C494| BEQ CODE_80C49D

|80C496| TXA
|80C497| SEC
|80C498| SBC.b #$10
|80C49A| TAX
|80C49B| BRA CODE_80C488

CODE_80C49D:
|80C49D| LDA.w $7E221F,X
|80C4A0| BNE CODE_80C4B9

|80C4A2| LDA.w $7E2210,Y
|80C4A5| STA.w $7E221F,X
|80C4A8| LDA.b #$00
|80C4AA| STA.w $7E2210,Y
|80C4AD| TXA
|80C4AE| SEC
|80C4AF| SBC.b #$10
|80C4B1| TAX
|80C4B2| TYA
|80C4B3| SEC
|80C4B4| SBC.b #$10
|80C4B6| TAY
|80C4B7| BRA CODE_80C488

CODE_80C4B9:
|80C4B9| RTS

CODE_80C4BA:
|80C4BA| CMP.b #$03
|80C4BC| BNE CODE_80C4C3

|80C4BE| LDA.b #$00
|80C4C0| STA.w $7E2220,Y

CODE_80C4C3:
|80C4C3| RTS

;===================================================================================================

ROUTINE_80C4C4:
|80C4C4| LDY.b #$C9
|80C4C6| STY.w $7E2001

CODE_80C4C9:
|80C4C9| LDX.b #$00
|80C4CB| LDY.w $7E2001

CODE_80C4CE:
|80C4CE| LDA.w $7E2220,Y
|80C4D1| BEQ CODE_80C4E8

|80C4D3| CMP.b #$FF
|80C4D5| BEQ CODE_80C4EF

|80C4D7| LDA.w $7E2230,Y
|80C4DA| BNE CODE_80C4E8

|80C4DC| LDA.w $7E2220,Y
|80C4DF| STA.w $7E2230,Y
|80C4E2| LDA.b #$00
|80C4E4| STA.w $7E2220,Y
|80C4E7| INX

CODE_80C4E8:
|80C4E8| TYA
|80C4E9| SEC
|80C4EA| SBC.b #$10
|80C4EC| TAY
|80C4ED| BNE CODE_80C4CE

CODE_80C4EF:
|80C4EF| TXA
|80C4F0| BNE CODE_80C4C9

|80C4F2| INC.w $7E2001
|80C4F5| LDY.w $7E2001
|80C4F8| LDA.w $7E2220,Y
|80C4FB| CMP.b #$FF
|80C4FD| BNE CODE_80C4C9

|80C4FF| RTS

;===================================================================================================

ROUTINE_80C500:
|80C500| JSR ROUTINE_80BC9B
|80C503| LDY.b #$D9
|80C505| STY.w $7E2001

CODE_80C508:
|80C508| LDA.b #$00
|80C50A| STA.w $7E2004
|80C50D| LDX.b #$00

CODE_80C50F:
|80C50F| TYA
|80C510| SEC
|80C511| SBC.b #$10
|80C513| TAY

CODE_80C514:
|80C514| LDA.w $7E2220,Y
|80C517| BEQ CODE_80C50F

|80C519| CMP.b #$FF
|80C51B| BEQ CODE_80C570

|80C51D| AND.b #$07
|80C51F| STA.w $7E2002
|80C522| LDA.w $7E2210,Y
|80C525| AND.b #$07
|80C527| CMP.w $7E2002
|80C52A| BNE CODE_80C50F

|80C52C| LDA.w $7E2220,Y
|80C52F| BIT.b #$10
|80C531| BEQ CODE_80C50F

|80C533| BIT.b #$80
|80C535| BNE CODE_80C53A

|80C537| INC.w $7E2004

CODE_80C53A:
|80C53A| AND.b #$07
|80C53C| STA.w $7E2002
|80C53F| INX

CODE_80C540:
|80C540| TYA
|80C541| SEC
|80C542| SBC.b #$10
|80C544| TAY
|80C545| LDA.w $7E2220,Y
|80C548| BEQ CODE_80C564

|80C54A| BIT.b #$10
|80C54C| BEQ CODE_80C564

|80C54E| CMP.b #$FF
|80C550| BEQ CODE_80C570

|80C552| AND.b #$07
|80C554| CMP.w $7E2002
|80C557| BNE CODE_80C564

|80C559| LDA.w $7E2220,Y
|80C55C| BMI CODE_80C561

|80C55E| INC.w $7E2004

CODE_80C561:
|80C561| INX
|80C562| BRA CODE_80C540

CODE_80C564:
|80C564| JSR ROUTINE_80C71A
|80C567| LDA.b #$00
|80C569| STA.w $7E2004
|80C56C| LDX.b #$00
|80C56E| BRA CODE_80C514

CODE_80C570:
|80C570| JSR ROUTINE_80C71A
|80C573| INC.w $7E2001
|80C576| LDY.w $7E2001
|80C579| LDA.w $7E2210,Y
|80C57C| CMP.b #$FF
|80C57E| BEQ CODE_80C583

|80C580| JMP.w CODE_80C508

CODE_80C583:
|80C583| LDY.b #$C8
|80C585| STY.w $7E2001

CODE_80C588:
|80C588| LDA.b #$00
|80C58A| STA.w $7E2004
|80C58D| LDX.b #$00

CODE_80C58F:
|80C58F| INY

CODE_80C590:
|80C590| LDA.w $7E2220,Y
|80C593| BEQ CODE_80C58F

|80C595| CMP.b #$FF
|80C597| BEQ CODE_80C5E8

|80C599| AND.b #$07
|80C59B| STA.w $7E2002
|80C59E| LDA.w $7E2221,Y
|80C5A1| AND.b #$07
|80C5A3| CMP.w $7E2002
|80C5A6| BNE CODE_80C58F

|80C5A8| LDA.w $7E2220,Y
|80C5AB| BIT.b #$10
|80C5AD| BEQ CODE_80C58F

|80C5AF| BIT.b #$80
|80C5B1| BNE CODE_80C5B6

|80C5B3| INC.w $7E2004

CODE_80C5B6:
|80C5B6| AND.b #$07
|80C5B8| STA.w $7E2002
|80C5BB| INX

CODE_80C5BC:
|80C5BC| INY
|80C5BD| LDA.w $7E2220,Y
|80C5C0| BEQ CODE_80C5DC

|80C5C2| BIT.b #$10
|80C5C4| BEQ CODE_80C5DC

|80C5C6| CMP.b #$FF
|80C5C8| BEQ CODE_80C5E8

|80C5CA| AND.b #$07
|80C5CC| CMP.w $7E2002
|80C5CF| BNE CODE_80C5DC

|80C5D1| LDA.w $7E2220,Y
|80C5D4| BMI CODE_80C5D9

|80C5D6| INC.w $7E2004

CODE_80C5D9:
|80C5D9| INX
|80C5DA| BRA CODE_80C5BC

CODE_80C5DC:
|80C5DC| JSR ROUTINE_80C7AB
|80C5DF| LDA.b #$00
|80C5E1| STA.w $7E2004
|80C5E4| LDX.b #$00
|80C5E6| BRA CODE_80C590

CODE_80C5E8:
|80C5E8| JSR ROUTINE_80C7AB
|80C5EB| LDA.w $7E2001
|80C5EE| SEC
|80C5EF| SBC.b #$10
|80C5F1| STA.w $7E2001
|80C5F4| LDY.w $7E2001
|80C5F7| LDA.w $7E2221,Y
|80C5FA| CMP.b #$FF
|80C5FC| BEQ CODE_80C601

|80C5FE| JMP.w CODE_80C588

CODE_80C601:
|80C601| LDY.b #$00
|80C603| STY.w $7E2005
|80C606| LDY.b #$DF
|80C608| STY.w $7E2001

CODE_80C60B:
|80C60B| LDA.b #$00
|80C60D| STA.w $7E2004
|80C610| LDX.b #$00

CODE_80C612:
|80C612| TYA
|80C613| SEC
|80C614| SBC.b #$11
|80C616| TAY

CODE_80C617:
|80C617| LDA.w $7E2220,Y
|80C61A| BEQ CODE_80C612

|80C61C| CMP.b #$FF
|80C61E| BEQ CODE_80C673

|80C620| AND.b #$07
|80C622| STA.w $7E2002
|80C625| LDA.w $7E220F,Y
|80C628| AND.b #$07
|80C62A| CMP.w $7E2002
|80C62D| BNE CODE_80C612

|80C62F| LDA.w $7E2220,Y
|80C632| BIT.b #$10
|80C634| BEQ CODE_80C612

|80C636| BIT.b #$80
|80C638| BNE CODE_80C63D

|80C63A| INC.w $7E2004

CODE_80C63D:
|80C63D| AND.b #$07
|80C63F| STA.w $7E2002
|80C642| INX

CODE_80C643:
|80C643| TYA
|80C644| SEC
|80C645| SBC.b #$11
|80C647| TAY
|80C648| LDA.w $7E2220,Y
|80C64B| BEQ CODE_80C667

|80C64D| BIT.b #$10
|80C64F| BEQ CODE_80C667

|80C651| CMP.b #$FF
|80C653| BEQ CODE_80C673

|80C655| AND.b #$07
|80C657| CMP.w $7E2002
|80C65A| BNE CODE_80C667

|80C65C| LDA.w $7E2220,Y
|80C65F| BMI CODE_80C664

|80C661| INC.w $7E2004

CODE_80C664:
|80C664| INX
|80C665| BRA CODE_80C643

CODE_80C667:
|80C667| JSR ROUTINE_80C83C
|80C66A| LDA.b #$00
|80C66C| STA.w $7E2004
|80C66F| LDX.b #$00
|80C671| BRA CODE_80C617

CODE_80C673:
|80C673| JSR ROUTINE_80C83C
|80C676| INC.w $7E2005
|80C679| LDX.w $7E2005
|80C67C| LDA.l UNREACH_80CCA3,X
|80C680| CMP.b #$FF
|80C682| BEQ CODE_80C68D

|80C684| STA.w $7E2001
|80C687| LDY.w $7E2001
|80C68A| JMP.w CODE_80C60B

CODE_80C68D:
|80C68D| LDY.b #$00
|80C68F| STY.w $7E2005
|80C692| LDY.b #$D8
|80C694| STY.w $7E2001

CODE_80C697:
|80C697| LDA.b #$00
|80C699| STA.w $7E2004
|80C69C| LDX.b #$00

CODE_80C69E:
|80C69E| TYA
|80C69F| SEC
|80C6A0| SBC.b #$0F
|80C6A2| TAY

CODE_80C6A3:
|80C6A3| LDA.w $7E2220,Y
|80C6A6| BEQ CODE_80C69E

|80C6A8| CMP.b #$FF
|80C6AA| BEQ CODE_80C6FF

|80C6AC| AND.b #$07
|80C6AE| STA.w $7E2002
|80C6B1| LDA.w $7E2211,Y
|80C6B4| AND.b #$07
|80C6B6| CMP.w $7E2002
|80C6B9| BNE CODE_80C69E

|80C6BB| LDA.w $7E2220,Y
|80C6BE| BIT.b #$10
|80C6C0| BEQ CODE_80C69E

|80C6C2| BIT.b #$80
|80C6C4| BNE CODE_80C6C9

|80C6C6| INC.w $7E2004

CODE_80C6C9:
|80C6C9| AND.b #$07
|80C6CB| STA.w $7E2002
|80C6CE| INX

CODE_80C6CF:
|80C6CF| TYA
|80C6D0| SEC
|80C6D1| SBC.b #$0F
|80C6D3| TAY
|80C6D4| LDA.w $7E2220,Y
|80C6D7| BEQ CODE_80C6F3

|80C6D9| BIT.b #$10
|80C6DB| BEQ CODE_80C6F3

|80C6DD| CMP.b #$FF
|80C6DF| BEQ CODE_80C6FF

|80C6E1| AND.b #$07
|80C6E3| CMP.w $7E2002
|80C6E6| BNE CODE_80C6F3

|80C6E8| LDA.w $7E2220,Y
|80C6EB| BMI CODE_80C6F0

|80C6ED| INC.w $7E2004

CODE_80C6F0:
|80C6F0| INX
|80C6F1| BRA CODE_80C6CF

CODE_80C6F3:
|80C6F3| JSR ROUTINE_80C8CD
|80C6F6| LDA.b #$00
|80C6F8| STA.w $7E2004
|80C6FB| LDX.b #$00
|80C6FD| BRA CODE_80C6A3

CODE_80C6FF:
|80C6FF| JSR ROUTINE_80C8CD
|80C702| INC.w $7E2005
|80C705| LDX.w $7E2005
|80C708| LDA.l UNREACH_80CCB0,X
|80C70C| CMP.b #$FF
|80C70E| BEQ CODE_80C719

|80C710| STA.w $7E2001
|80C713| LDY.w $7E2001
|80C716| JMP.w CODE_80C697

CODE_80C719:
|80C719| RTS

;===================================================================================================

ROUTINE_80C71A:
|80C71A| STX.w $7E2003
|80C71D| CPX.w $7E2805
|80C720| BCC CODE_80C749

|80C722| LDA.w $7E2004
|80C725| BEQ CODE_80C749

|80C727| LDA.l UNREACH_80C341,X
|80C72B| CLC
|80C72C| ADC.w $7E2003
|80C72F| STA.w $7E2006
|80C732| LDX.w $7E2002
|80C735| LDA.w $7E2006
|80C738| CLC
|80C739| ADC.w $7E2331,X
|80C73C| STA.w $7E2331,X
|80C73F| LDA.w $7E2339,X
|80C742| CLC
|80C743| ADC.w $7E2004
|80C746| STA.w $7E2339,X

CODE_80C749:
|80C749| LDA.w $7E280B
|80C74C| BEQ CODE_80C778

|80C74E| LDX.w $7E2003
|80C751| CPX.w $7E280A
|80C754| BCC CODE_80C778

|80C756| LDA.l UNREACH_80C341,X
|80C75A| CLC
|80C75B| ADC.w $7E2003
|80C75E| STA.w $7E2006
|80C761| LDX.w $7E2002
|80C764| LDA.w $7E2006
|80C767| CLC
|80C768| ADC.w $7E2341,X
|80C76B| STA.w $7E2341,X
|80C76E| LDA.w $7E2349,X
|80C771| CLC
|80C772| ADC.w $7E2004
|80C775| STA.w $7E2349,X

CODE_80C778:
|80C778| LDA.w $7E2810
|80C77B| BEQ CODE_80C7A7

|80C77D| LDX.w $7E2003
|80C780| CPX.w $7E280F
|80C783| BCC CODE_80C7A7

|80C785| LDA.l UNREACH_80C341,X
|80C789| CLC
|80C78A| ADC.w $7E2003
|80C78D| STA.w $7E2006
|80C790| LDX.w $7E2002
|80C793| LDA.w $7E2006
|80C796| CLC
|80C797| ADC.w $7E2351,X
|80C79A| STA.w $7E2351,X
|80C79D| LDA.w $7E2359,X
|80C7A0| CLC
|80C7A1| ADC.w $7E2004
|80C7A4| STA.w $7E2359,X

CODE_80C7A7:
|80C7A7| LDX.w $7E2003
|80C7AA| RTS

;===================================================================================================

ROUTINE_80C7AB:
|80C7AB| STX.w $7E2003
|80C7AE| CPX.w $7E2805
|80C7B1| BCC CODE_80C7DA

|80C7B3| LDA.w $7E2004
|80C7B6| BEQ CODE_80C7DA

|80C7B8| LDA.l UNREACH_80C34D,X
|80C7BC| CLC
|80C7BD| ADC.w $7E2003
|80C7C0| STA.w $7E2006
|80C7C3| LDX.w $7E2002
|80C7C6| LDA.w $7E2006
|80C7C9| CLC
|80C7CA| ADC.w $7E2331,X
|80C7CD| STA.w $7E2331,X
|80C7D0| LDA.w $7E2339,X
|80C7D3| CLC
|80C7D4| ADC.w $7E2004
|80C7D7| STA.w $7E2339,X

CODE_80C7DA:
|80C7DA| LDA.w $7E280C
|80C7DD| BEQ CODE_80C809

|80C7DF| LDX.w $7E2003
|80C7E2| CPX.w $7E280A
|80C7E5| BCC CODE_80C809

|80C7E7| LDA.l UNREACH_80C34D,X
|80C7EB| CLC
|80C7EC| ADC.w $7E2003
|80C7EF| STA.w $7E2006
|80C7F2| LDX.w $7E2002
|80C7F5| LDA.w $7E2006
|80C7F8| CLC
|80C7F9| ADC.w $7E2341,X
|80C7FC| STA.w $7E2341,X
|80C7FF| LDA.w $7E2349,X
|80C802| CLC
|80C803| ADC.w $7E2004
|80C806| STA.w $7E2349,X

CODE_80C809:
|80C809| LDA.w $7E2811
|80C80C| BEQ CODE_80C838

|80C80E| LDX.w $7E2003
|80C811| CPX.w $7E280F
|80C814| BCC CODE_80C838

|80C816| LDA.l UNREACH_80C34D,X
|80C81A| CLC
|80C81B| ADC.w $7E2003
|80C81E| STA.w $7E2006
|80C821| LDX.w $7E2002
|80C824| LDA.w $7E2006
|80C827| CLC
|80C828| ADC.w $7E2351,X
|80C82B| STA.w $7E2351,X
|80C82E| LDA.w $7E2359,X
|80C831| CLC
|80C832| ADC.w $7E2004
|80C835| STA.w $7E2359,X

CODE_80C838:
|80C838| LDX.w $7E2003
|80C83B| RTS

;===================================================================================================

ROUTINE_80C83C:
|80C83C| STX.w $7E2003
|80C83F| CPX.w $7E2805
|80C842| BCC CODE_80C86B

|80C844| LDA.w $7E2004
|80C847| BEQ CODE_80C86B

|80C849| LDA.l UNREACH_80C34D,X
|80C84D| CLC
|80C84E| ADC.w $7E2003
|80C851| STA.w $7E2006
|80C854| LDX.w $7E2002
|80C857| LDA.w $7E2006
|80C85A| CLC
|80C85B| ADC.w $7E2331,X
|80C85E| STA.w $7E2331,X
|80C861| LDA.w $7E2339,X
|80C864| CLC
|80C865| ADC.w $7E2004
|80C868| STA.w $7E2339,X

CODE_80C86B:
|80C86B| LDA.w $7E280D
|80C86E| BEQ CODE_80C89A

|80C870| LDX.w $7E2003
|80C873| CPX.w $7E280A
|80C876| BCC CODE_80C89A

|80C878| LDA.l UNREACH_80C34D,X
|80C87C| CLC
|80C87D| ADC.w $7E2003
|80C880| STA.w $7E2006
|80C883| LDX.w $7E2002
|80C886| LDA.w $7E2006
|80C889| CLC
|80C88A| ADC.w $7E2341,X
|80C88D| STA.w $7E2341,X
|80C890| LDA.w $7E2349,X
|80C893| CLC
|80C894| ADC.w $7E2004
|80C897| STA.w $7E2349,X

CODE_80C89A:
|80C89A| LDA.w $7E2812
|80C89D| BEQ CODE_80C8C9

|80C89F| LDX.w $7E2003
|80C8A2| CPX.w $7E280F
|80C8A5| BCC CODE_80C8C9

|80C8A7| LDA.l UNREACH_80C34D,X
|80C8AB| CLC
|80C8AC| ADC.w $7E2003
|80C8AF| STA.w $7E2006
|80C8B2| LDX.w $7E2002
|80C8B5| LDA.w $7E2006
|80C8B8| CLC
|80C8B9| ADC.w $7E2351,X
|80C8BC| STA.w $7E2351,X
|80C8BF| LDA.w $7E2359,X
|80C8C2| CLC
|80C8C3| ADC.w $7E2004
|80C8C6| STA.w $7E2359,X

CODE_80C8C9:
|80C8C9| LDX.w $7E2003
|80C8CC| RTS

;===================================================================================================

ROUTINE_80C8CD:
|80C8CD| STX.w $7E2003
|80C8D0| CPX.w $7E2805
|80C8D3| BCC CODE_80C8FC

|80C8D5| LDA.w $7E2004
|80C8D8| BEQ CODE_80C8FC

|80C8DA| LDA.l UNREACH_80C34D,X
|80C8DE| CLC
|80C8DF| ADC.w $7E2003
|80C8E2| STA.w $7E2006
|80C8E5| LDX.w $7E2002
|80C8E8| LDA.w $7E2006
|80C8EB| CLC
|80C8EC| ADC.w $7E2331,X
|80C8EF| STA.w $7E2331,X
|80C8F2| LDA.w $7E2339,X
|80C8F5| CLC
|80C8F6| ADC.w $7E2004
|80C8F9| STA.w $7E2339,X

CODE_80C8FC:
|80C8FC| LDA.w $7E280E
|80C8FF| BEQ CODE_80C92B

|80C901| LDX.w $7E2003
|80C904| CPX.w $7E280A
|80C907| BCC CODE_80C92B

|80C909| LDA.l UNREACH_80C34D,X
|80C90D| CLC
|80C90E| ADC.w $7E2003
|80C911| STA.w $7E2006
|80C914| LDX.w $7E2002
|80C917| LDA.w $7E2006
|80C91A| CLC
|80C91B| ADC.w $7E2341,X
|80C91E| STA.w $7E2341,X
|80C921| LDA.w $7E2349,X
|80C924| CLC
|80C925| ADC.w $7E2004
|80C928| STA.w $7E2349,X

CODE_80C92B:
|80C92B| LDA.w $7E2813
|80C92E| BEQ CODE_80C95A

|80C930| LDX.w $7E2003
|80C933| CPX.w $7E280F
|80C936| BCC CODE_80C95A

|80C938| LDA.l UNREACH_80C34D,X
|80C93C| CLC
|80C93D| ADC.w $7E2003
|80C940| STA.w $7E2006
|80C943| LDX.w $7E2002
|80C946| LDA.w $7E2006
|80C949| CLC
|80C94A| ADC.w $7E2351,X
|80C94D| STA.w $7E2351,X
|80C950| LDA.w $7E2359,X
|80C953| CLC
|80C954| ADC.w $7E2004
|80C957| STA.w $7E2359,X

CODE_80C95A:
|80C95A| LDX.w $7E2003
|80C95D| RTS

;===================================================================================================

ROUTINE_80C95E:
|80C95E| LDX.w $7E2002
|80C961| LDA.w $7E2006
|80C964| CLC
|80C965| ADC.w $7E2331,X
|80C968| STA.w $7E2331,X
|80C96B| LDA.w $7E2339,X
|80C96E| CLC
|80C96F| ADC.w $7E2004
|80C972| STA.w $7E2339,X
|80C975| RTS

;===================================================================================================

ROUTINE_80C976:
|80C976| LDX.w $7E2002
|80C979| LDA.w $7E2006
|80C97C| CLC
|80C97D| ADC.w $7E2341,X
|80C980| STA.w $7E2341,X
|80C983| LDA.w $7E2349,X
|80C986| CLC
|80C987| ADC.w $7E2004
|80C98A| STA.w $7E2349,X
|80C98D| RTS

;===================================================================================================

ROUTINE_80C98E:
|80C98E| LDX.w $7E2002
|80C991| LDA.w $7E2006
|80C994| CLC
|80C995| ADC.w $7E2351,X
|80C998| STA.w $7E2351,X
|80C99B| LDA.w $7E2359,X
|80C99E| CLC
|80C99F| ADC.w $7E2004
|80C9A2| STA.w $7E2359,X
|80C9A5| RTS

;===================================================================================================

ROUTINE_80C9A6:
|80C9A6| PHP
|80C9A7| PHB
|80C9A8| PHK
|80C9A9| PLB
|80C9AA| LDX.w $1373
|80C9AD| CPX.b #$12
|80C9AF| BCS CODE_80C9E6

|80C9B1| LDA.w $1377
|80C9B4| BEQ CODE_80C9BC

|80C9B6| LDA.l UNREACH_80C9FB,X
|80C9BA| BRA CODE_80C9C0

CODE_80C9BC:
|80C9BC| LDA.l UNREACH_80C9E9,X

CODE_80C9C0:
|80C9C0| STA.w $1BB1
|80C9C3| LDA.w $1BB1
|80C9C6| ASL A
|80C9C7| TAX
|80C9C8| LDA.l PTR16_80CA0D,X
|80C9CC| STA.b $12
|80C9CE| LDA.l PTR16_80CA0E,X
|80C9D2| STA.b $13
|80C9D4| LDX.b #$00
|80C9D6| LDY.b #$00

CODE_80C9D8:
|80C9D8| LDA.b ($12),Y
|80C9DA| CMP.b #$FF
|80C9DC| BEQ CODE_80C9E6

|80C9DE| STA.l $7E27F4,X
|80C9E2| INX
|80C9E3| INY
|80C9E4| BRA CODE_80C9D8

CODE_80C9E6:
|80C9E6| PLB
|80C9E7| PLP
|80C9E8| RTS

UNREACH_80C9E9:
|80C9E9| db $03,$03,$03,$03,$03,$03,$03,$03
|80C9F1| db $03,$03,$03,$03,$03,$03,$03,$03
|80C9F9| db $03,$03

UNREACH_80C9FB:
|80C9FB| db $04,$04,$04,$04,$04,$04,$04,$04
|80CA03| db $05,$05,$05,$05,$05,$05,$05,$05
|80CA0B| db $06,$06

PTR16_80CA0D:
|80CA0D| dw UNREACH_00CA2D
|80CA0F| dw UNREACH_00CA4E
|80CA11| dw UNREACH_00CA6F
|80CA13| dw UNREACH_00CA90
|80CA15| dw UNREACH_00CAB1
|80CA17| dw UNREACH_00CAD2
|80CA19| dw UNREACH_00CAF3
|80CA1B| dw UNREACH_00CB14
|80CA1D| dw UNREACH_00CB35
|80CA1F| dw UNREACH_00CB56
|80CA21| dw UNREACH_00CB77
|80CA23| dw UNREACH_00CB98
|80CA25| dw UNREACH_00CBB9
|80CA27| dw UNREACH_00CBDA
|80CA29| dw UNREACH_00CBFB
|80CA2B| dw UNREACH_00CC1C
|80CA2D| db $01,$01,$03,$01,$01,$01,$01,$03
|80CA35| db $01,$01,$00,$00,$03,$00,$00,$01
|80CA3D| db $01,$03,$01,$01,$01,$01,$02,$01
|80CA45| db $01,$00,$00,$02,$00,$00,$01,$01
|80CA4D| db $FF,$02,$02,$03,$01,$01,$01,$01
|80CA55| db $03,$01,$01,$00,$00,$03,$00,$00
|80CA5D| db $01,$01,$03,$01,$01,$01,$01,$02
|80CA65| db $01,$01,$00,$00,$02,$00,$00,$01
|80CA6D| db $01,$FF,$03,$03,$03,$01,$01,$01
|80CA75| db $01,$03,$01,$01,$00,$00,$03,$00
|80CA7D| db $00,$01,$01,$03,$01,$01,$01,$01
|80CA85| db $02,$01,$01,$00,$00,$02,$00,$00
|80CA8D| db $01,$01,$FF,$04,$04,$03,$01,$01
|80CA95| db $01,$01,$03,$01,$01,$01,$01,$03
|80CA9D| db $00,$00,$01,$01,$03,$01,$01,$01
|80CAA5| db $01,$02,$01,$01,$01,$01,$02,$00
|80CAAD| db $00,$01,$01,$FF,$05,$05,$03,$01
|80CAB5| db $01,$01,$01,$03,$01,$01,$01,$01
|80CABD| db $03,$00,$00,$01,$01,$03,$01,$01
|80CAC5| db $01,$01,$02,$01,$01,$01,$01,$02
|80CACD| db $00,$00,$01,$01,$FF,$06,$06,$03
|80CAD5| db $01,$01,$01,$01,$03,$01,$01,$01
|80CADD| db $01,$03,$00,$00,$01,$01,$03,$01
|80CAE5| db $01,$01,$01,$02,$01,$01,$01,$01
|80CAED| db $02,$00,$00,$01,$01,$FF,$07,$07
|80CAF5| db $03,$01,$01,$01,$01,$03,$01,$01
|80CAFD| db $01,$01,$03,$00,$00,$01,$01,$03
|80CB05| db $01,$01,$01,$01,$02,$01,$01,$01
|80CB0D| db $01,$02,$00,$00,$01,$01,$FF,$08
|80CB15| db $08,$03,$01,$01,$01,$01,$03,$01
|80CB1D| db $01,$00,$00,$03,$00,$00,$01,$01
|80CB25| db $03,$01,$01,$01,$01,$02,$01,$01
|80CB2D| db $00,$00,$02,$00,$00,$01,$01,$FF
|80CB35| db $08,$09,$03,$01,$01,$01,$01,$03
|80CB3D| db $01,$01,$00,$00,$03,$00,$00,$01
|80CB45| db $01,$03,$01,$01,$01,$01,$02,$01
|80CB4D| db $01,$00,$00,$02,$00,$00,$01,$01
|80CB55| db $FF,$08,$0A,$03,$01,$01,$01,$01
|80CB5D| db $03,$01,$01,$00,$00,$03,$00,$00
|80CB65| db $01,$01,$03,$01,$01,$01,$01,$02
|80CB6D| db $01,$01,$00,$00,$02,$00,$00,$01
|80CB75| db $01,$FF,$08,$0B,$03,$01,$01,$01
|80CB7D| db $01,$03,$01,$01,$00,$00,$03,$00
|80CB85| db $00,$01,$01,$03,$01,$01,$01,$01
|80CB8D| db $02,$01,$01,$00,$00,$02,$00,$00
|80CB95| db $01,$01,$FF,$08,$0C,$03,$01,$01
|80CB9D| db $01,$01,$03,$01,$01,$00,$00,$03
|80CBA5| db $00,$00,$01,$01,$03,$01,$01,$01
|80CBAD| db $01,$02,$01,$01,$00,$00,$02,$00
|80CBB5| db $00,$01,$01,$FF,$08,$0D,$03,$01
|80CBBD| db $01,$01,$01,$03,$01,$01,$00,$00
|80CBC5| db $03,$00,$00,$01,$01,$03,$01,$01
|80CBCD| db $01,$01,$02,$01,$01,$00,$00,$02
|80CBD5| db $00,$00,$01,$01,$FF,$08,$0E,$03
|80CBDD| db $01,$01,$01,$01,$03,$01,$01,$00
|80CBE5| db $00,$03,$00,$00,$01,$01,$03,$01
|80CBED| db $01,$01,$01,$02,$01,$01,$00,$00
|80CBF5| db $02,$00,$00,$01,$01,$FF,$08,$0F
|80CBFD| db $03,$01,$01,$01,$01,$03,$01,$01
|80CC05| db $00,$00,$03,$00,$00,$01,$01,$03
|80CC0D| db $01,$01,$01,$01,$02,$01,$01,$00
|80CC15| db $00,$02,$00,$00,$01,$01,$FF,$08
|80CC1D| db $10,$03,$01,$01,$01,$01,$03,$01
|80CC25| db $01,$00,$00,$03,$00,$00,$01,$01
|80CC2D| db $03,$01,$01,$01,$01,$02,$01,$01
|80CC35| db $00,$00,$02,$00,$00,$01,$01,$FF
|80CC3D| PHP
|80CC3E| PHB
|80CC3F| PHK
|80CC40| PLB
|80CC41| SEP #$30
|80CC43| LDA.b #$00
|80CC45| PHA
|80CC46| PLB
|80CC47| LDX.w $1BB2
|80CC4A| LDA.l $001BB3
|80CC4E| STA.l $7E3A00,X
|80CC52| LDA.b $E1
|80CC54| STA.l $7E3A01,X
|80CC58| INC.w $1BB2
|80CC5B| INC.w $1BB2
|80CC5E| PLB
|80CC5F| PLP
|80CC60| RTL

;===================================================================================================

ROUTINE_80CC61:
|80CC61| PHP
|80CC62| PHB
|80CC63| PHK
|80CC64| PLB
|80CC65| SEP #$30
|80CC67| LDA.b #$00
|80CC69| PHA
|80CC6A| PLB
|80CC6B| LDA.b #$80
|80CC6D| STA.w WRIO
|80CC70| LDA.w SLVH

CODE_80CC73:
|80CC73| LDA.w STAT78
|80CC76| AND.b #$40
|80CC78| BEQ CODE_80CC73

|80CC7A| LDX.w $1BB0
|80CC7D| LDA.w OPVCT
|80CC80| STA.l $7E3800,X
|80CC84| LDA.w OPVCT
|80CC87| AND.b #$01
|80CC89| STA.l $7E3900,X
|80CC8D| INC.w $1BB0
|80CC90| PLB
|80CC91| PLP
|80CC92| RTL

;===================================================================================================

ROUTINE_80CC93:
|80CC93| LDA.w $7E27EA
|80CC96| BNE CODE_80CC9A

|80CC98| CLC
|80CC99| RTS

CODE_80CC9A:
|80CC9A| DEC.w $7E27EA
|80CC9D| LDA.b #$04
|80CC9F| STA.b $A8
|80CCA1| SEC
|80CCA2| RTS

UNREACH_80CCA3:
|80CCA3| db $DF,$DE,$DD,$DC,$5F,$6F,$7F,$8F
|80CCAB| db $9F,$AF,$BF,$CF,$FF

UNREACH_80CCB0:
|80CCB0| db $D8,$D9,$DA,$DB,$58,$68,$78,$88
|80CCB8| db $98,$A8,$B8,$C8,$FF

;===================================================================================================

ROUTINE_80CCBD:
|80CCBD| PHP
|80CCBE| LDX.w $1411
|80CCC1| LDA.l UNREACH_80CCCD,X
|80CCC5| ORA.w $1415
|80CCC8| STA.w $1416
|80CCCB| PLP
|80CCCC| RTS

UNREACH_80CCCD:
|80CCCD| db $00,$10,$20,$30,$40,$50,$60,$70
|80CCD5| db $80,$90,$A0,$B0,$C0,$D0,$E0,$00
|80CCDD| db $00

;===================================================================================================

UNREACH_80CCDE:
|80CCDE| db $02,$00,$20,$7F,$00,$10,$80
|80CCE5| db $00,$00

;===================================================================================================

ROUTINE_80CCE7:
|80CCE7| PHP
|80CCE8| JSL WaitForNMIWithFBlank
|80CCEC| SEP #$30
|80CCEE| STZ.w TM
|80CCF1| STZ.b $80
|80CCF3| STZ.w TS
|80CCF6| STZ.b $81
|80CCF8| JSR ROUTINE_808000
|80CCFB| JSR ROUTINE_808036
|80CCFE| REP #$30
|80CD00| STZ.w $0800
|80CD03| STZ.w $0806
|80CD06| STZ.w $0808
|80CD09| STZ.w $0802
|80CD0C| LDA.w #$8000
|80CD0F| STA.b $01
|80CD11| LDA.w #UNREACH_80CCDE
|80CD14| STA.b $00
|80CD16| JSL SomeDMAThing_808915
|80CD1A| REP #$20
|80CD1C| LDA.w #$0000
|80CD1F| STA.w $0800
|80CD22| JSL EnableNMI_808334
|80CD26| JSL WaitForNMIWithoutFBlank
|80CD2A| PLP

CODE_80CD2B:
|80CD2B| JSL ClearOAMProbably_808506
|80CD2F| LDA.w $0800
|80CD32| AND.w #$00FF
|80CD35| ASL A
|80CD36| TAX
|80CD37| JSR.w (PTR16_80CD43,X)
|80CD3A| JSR ROUTINE_80D08D
|80CD3D| JSL WaitForNMI
|80CD41| BRA CODE_80CD2B

PTR16_80CD43:
|80CD43| dw ROUTINE_80CD47
|80CD45| dw ROUTINE_80CD4C

;===================================================================================================

ROUTINE_80CD47:
|80CD47| JSL ROUTINE_818000
|80CD4B| RTS

;===================================================================================================

ROUTINE_80CD4C:
|80CD4C| PHP
|80CD4D| PHB
|80CD4E| PHK
|80CD4F| PLB
|80CD50| SEP #$20
|80CD52| LDA.w $0693
|80CD55| BEQ CODE_80CD5D

|80CD57| JSL ROUTINE_82D36E
|80CD5B| SEP #$20

CODE_80CD5D:
|80CD5D| LDA.w $0691
|80CD60| BNE CODE_80CD6F

|80CD62| LDA.w $0804
|80CD65| BEQ CODE_80CD6F

|80CD67| CMP.b #$05
|80CD69| BCS CODE_80CD6F

|80CD6B| JSL ROUTINE_83D926

CODE_80CD6F:
|80CD6F| REP #$20
|80CD71| LDA.w $0804
|80CD74| AND.w #$00FF
|80CD77| ASL A
|80CD78| TAX
|80CD79| SEP #$20
|80CD7B| JSR.w (PTR16_80CD91,X)
|80CD7E| SEP #$20
|80CD80| LDA.w $0804
|80CD83| BEQ CODE_80CD8E

|80CD85| CMP.b #$06
|80CD87| BCS CODE_80CD8E

|80CD89| LDA.b #$01
|80CD8B| STA.w $12E6

CODE_80CD8E:
|80CD8E| PLB
|80CD8F| PLP
|80CD90| RTS

PTR16_80CD91:
|80CD91| dw ROUTINE_80CDB1
|80CD93| dw ROUTINE_80CF79
|80CD95| dw ROUTINE_80CFC9
|80CD97| dw ROUTINE_80CFFE
|80CD99| dw ROUTINE_80D034
|80CD9B| dw ROUTINE_80D03D
|80CD9D| dw ROUTINE_80D042
|80CD9F| dw ROUTINE_80D047
|80CDA1| dw ROUTINE_80D04C
|80CDA3| dw ROUTINE_80D051
|80CDA5| dw ROUTINE_80D056
|80CDA7| dw ROUTINE_80D05F
|80CDA9| dw $0000
|80CDAB| dw $0000
|80CDAD| dw $0000
|80CDAF| dw ROUTINE_80D064

;===================================================================================================

ROUTINE_80CDB1:
|80CDB1| SEP #$20
|80CDB3| LDA.w $068D
|80CDB6| BEQ CODE_80CDDD

|80CDB8| LDA.w $138B
|80CDBB| BEQ CODE_80CDDD

|80CDBD| STZ.w $138B
|80CDC0| JSL ROUTINE_839951
|80CDC4| JSL ROUTINE_838F39
|80CDC8| REP #$20
|80CDCA| LDA.w #$0006
|80CDCD| STA.w $0804
|80CDD0| LDA.w #$0000
|80CDD3| STA.w $0806
|80CDD6| LDA.w #$0000
|80CDD9| STA.w $0808
|80CDDC| RTS

CODE_80CDDD:
|80CDDD| LDA.w $068C
|80CDE0| BEQ CODE_80CDE5

|80CDE2| JMP.w CODE_80CE25

CODE_80CDE5:
|80CDE5| JSL ROUTINE_808628
|80CDE9| JSL WaitForNMIWithFBlank
|80CDED| REP #$20
|80CDEF| STZ.b $E3
|80CDF1| STZ.b $E5
|80CDF3| STZ.b $E7
|80CDF5| STZ.b $E9
|80CDF7| STZ.b $EB
|80CDF9| STZ.b $ED
|80CDFB| JSL ROUTINE_839951
|80CDFF| JSL ROUTINE_838F39
|80CE03| SEP #$30
|80CE05| LDA.w $0695
|80CE08| BNE CODE_80CE19

|80CE0A| LDA.w $0691
|80CE0D| BNE CODE_80CE14

|80CE0F| JSR ROUTINE_80CE60
|80CE12| BRA CODE_80CE1C

CODE_80CE14:
|80CE14| JSR ROUTINE_80CEBD
|80CE17| BRA CODE_80CE1C

CODE_80CE19:
|80CE19| JSR ROUTINE_80CF2B

CODE_80CE1C:
|80CE1C| JSL WaitForNMIWithoutFBlank
|80CE20| JSL ROUTINE_8085AA
|80CE24| RTS

CODE_80CE25:
|80CE25| LDA.b #$01
|80CE27| STA.b $6B
|80CE29| JSL ROUTINE_839951
|80CE2D| JSL ROUTINE_838F39
|80CE31| JSL ROUTINE_8398BF
|80CE35| JSL ROUTINE_88C622
|80CE39| JSL ROUTINE_83B9A3
|80CE3D| JSR ROUTINE_80D0FC
|80CE40| JSR ROUTINE_80D337
|80CE43| JSL ROUTINE_83BADE
|80CE47| JSL ROUTINE_85F8AB
|80CE4B| REP #$20
|80CE4D| LDA.w #$0001
|80CE50| STA.w $0804
|80CE53| LDA.w #$0000
|80CE56| STA.w $0806
|80CE59| LDA.w #$0000
|80CE5C| STA.w $0808
|80CE5F| RTS

;===================================================================================================

ROUTINE_80CE60:
|80CE60| SEP #$20
|80CE62| STZ.b $9C
|80CE64| STZ.w HDMAEN
|80CE67| LDA.b #$19
|80CE69| STA.w BG1SC
|80CE6C| STA.b $70
|80CE6E| LDA.b #$69
|80CE70| STA.w BG2SC
|80CE73| STA.b $71
|80CE75| LDA.b #$79
|80CE77| STA.w BG3SC
|80CE7A| STA.b $72
|80CE7C| LDA.b #$50
|80CE7E| STA.w BG12NBA
|80CE81| STA.b $74
|80CE83| LDA.b #$07
|80CE85| STA.w BG34NBA
|80CE88| STA.b $75
|80CE8A| JSL ROUTINE_8398BF
|80CE8E| JSL ROUTINE_88C622
|80CE92| JSL ROUTINE_83903E
|80CE96| JSL ROUTINE_83D901
|80CE9A| JSL ROUTINE_83BADE
|80CE9E| JSR ROUTINE_80D0FC
|80CEA1| JSR ROUTINE_80D337
|80CEA4| JSL ROUTINE_85F8AB
|80CEA8| REP #$20
|80CEAA| LDA.w #$0001
|80CEAD| STA.w $0804
|80CEB0| LDA.w #$0000
|80CEB3| STA.w $0806
|80CEB6| LDA.w #$0000
|80CEB9| STA.w $0808
|80CEBC| RTS

;===================================================================================================

ROUTINE_80CEBD:
|80CEBD| SEP #$20
|80CEBF| STZ.b $9C
|80CEC1| STZ.w HDMAEN
|80CEC4| LDA.b #$19
|80CEC6| STA.w BG1SC
|80CEC9| STA.b $70
|80CECB| LDA.b #$69
|80CECD| STA.w BG2SC
|80CED0| STA.b $71
|80CED2| LDA.b #$79
|80CED4| STA.w BG3SC
|80CED7| STA.b $72
|80CED9| LDA.b #$50
|80CEDB| STA.w BG12NBA
|80CEDE| STA.b $74
|80CEE0| LDA.b #$07
|80CEE2| STA.w BG34NBA
|80CEE5| STA.b $75
|80CEE7| JSL ROUTINE_8398EF
|80CEEB| JSL ROUTINE_88C622
|80CEEF| SEP #$30
|80CEF1| LDA.w $0691
|80CEF4| BPL CODE_80CF00

|80CEF6| JSL ROUTINE_8090E0
|80CEFA| JSL ROUTINE_83955D
|80CEFE| BRA CODE_80CF04

CODE_80CF00:
|80CF00| JSL ROUTINE_83943E

CODE_80CF04:
|80CF04| JSL SomeRNGFiller83A9D3
|80CF08| JSL ROUTINE_83BADE
|80CF0C| JSR ROUTINE_80D0FC
|80CF0F| JSR ROUTINE_80D337
|80CF12| JSL ROUTINE_85F8AB
|80CF16| REP #$20
|80CF18| LDA.w #$0001
|80CF1B| STA.w $0804
|80CF1E| LDA.w #$0000
|80CF21| STA.w $0806
|80CF24| LDA.w #$0000
|80CF27| STA.w $0808
|80CF2A| RTS

;===================================================================================================

ROUTINE_80CF2B:
|80CF2B| SEP #$20
|80CF2D| STZ.b $9C
|80CF2F| STZ.w HDMAEN
|80CF32| LDA.b #$19
|80CF34| STA.w BG1SC
|80CF37| STA.b $70
|80CF39| LDA.b #$69
|80CF3B| STA.w BG2SC
|80CF3E| STA.b $71
|80CF40| LDA.b #$40
|80CF42| STA.w BG12NBA
|80CF45| STA.b $74
|80CF47| LDA.b #$07
|80CF49| STA.w BG34NBA
|80CF4C| STA.b $75
|80CF4E| JSL ROUTINE_839923
|80CF52| JSL ROUTINE_88C622
|80CF56| JSL ROUTINE_8392F7
|80CF5A| JSL ROUTINE_83D901
|80CF5E| JSR ROUTINE_80D0FC
|80CF61| JSR ROUTINE_80D337
|80CF64| REP #$20
|80CF66| LDA.w #$0005
|80CF69| STA.w $0804
|80CF6C| LDA.w #$0000
|80CF6F| STA.w $0806
|80CF72| LDA.w #$0000
|80CF75| STA.w $0808
|80CF78| RTS

;===================================================================================================

ROUTINE_80CF79:
|80CF79| REP #$20
|80CF7B| LDA.w $1328
|80CF7E| BEQ CODE_80CF96

|80CF80| DEC.w $132C
|80CF83| BPL CODE_80CF96

|80CF85| JSL ROUTINE_839FAE
|80CF89| JSL ROUTINE_88CA77
|80CF8D| REP #$20
|80CF8F| LDA.w #$001C
|80CF92| STA.l $000102

CODE_80CF96:
|80CF96| LDA.w $1322
|80CF99| BEQ CODE_80CFB4

|80CF9B| DEC.w $1326
|80CF9E| BPL CODE_80CFC4

|80CFA0| JSL ROUTINE_839F65
|80CFA4| JSL ROUTINE_88CA4E
|80CFA8| REP #$20
|80CFAA| LDA.w #$001C
|80CFAD| STA.l $000102
|80CFB1| LDA.w $1322

CODE_80CFB4:
|80CFB4| ORA.w $1328
|80CFB7| BNE CODE_80CFC4

|80CFB9| JSL ROUTINE_83AA43
|80CFBD| SEP #$20
|80CFBF| LDA.b #$02
|80CFC1| STA.w $0804

CODE_80CFC4:
|80CFC4| JSL ROUTINE_88C69A
|80CFC8| RTS

;===================================================================================================

ROUTINE_80CFC9:
|80CFC9| SEP #$30
|80CFCB| LDA.w $0695
|80CFCE| BNE CODE_80CFDB

|80CFD0| LDA.w $0691
|80CFD3| BNE CODE_80CFE1

|80CFD5| JSL ROUTINE_839BEC
|80CFD9| BRA CODE_80CFE5

CODE_80CFDB:
|80CFDB| JSL ROUTINE_839C23
|80CFDF| BRA CODE_80CFE5

CODE_80CFE1:
|80CFE1| JSL ROUTINE_839C6D

CODE_80CFE5:
|80CFE5| SEP #$20
|80CFE7| LDA.w $1330
|80CFEA| ORA.w $1331
|80CFED| BNE CODE_80CFF5

|80CFEF| JSR ROUTINE_80D13B
|80CFF2| JSR ROUTINE_80D0CD

CODE_80CFF5:
|80CFF5| JSL ROUTINE_88C69A
|80CFF9| JSL ROUTINE_88CAF8
|80CFFD| RTS

;===================================================================================================

ROUTINE_80CFFE:
|80CFFE| JSL ROUTINE_88CB0D
|80D002| SEP #$20
|80D004| LDA.w $068F
|80D007| BEQ CODE_80D02F

|80D009| LDA.w $138C
|80D00C| BEQ CODE_80D02F

|80D00E| REP #$20
|80D010| LDA.b $AD
|80D012| BIT.w #$9080
|80D015| BEQ CODE_80D02F

|80D017| LDA.w #$0002
|80D01A| STA.l $000102
|80D01E| SEP #$20
|80D020| LDA.b #$FF
|80D022| STA.w $1A97
|80D025| LDA.b #$00
|80D027| STA.w $0800
|80D02A| LDA.b #$18
|80D02C| STA.w $0802

CODE_80D02F:
|80D02F| JSL ROUTINE_88CAF8
|80D033| RTS

;===================================================================================================

ROUTINE_80D034:
|80D034| JSL ROUTINE_88CB64
|80D038| JSL ROUTINE_88CAF8
|80D03C| RTS

;===================================================================================================

ROUTINE_80D03D:
|80D03D| JSL ROUTINE_81D39A
|80D041| RTS

;===================================================================================================

ROUTINE_80D042:
|80D042| JSL ROUTINE_83CF39
|80D046| RTS

;===================================================================================================

ROUTINE_80D047:
|80D047| JSL ROUTINE_83D0B7
|80D04B| RTS

;===================================================================================================

ROUTINE_80D04C:
|80D04C| JSL ROUTINE_82AF7B
|80D050| RTS

;===================================================================================================

ROUTINE_80D051:
|80D051| JSL ROUTINE_83D0DC
|80D055| RTS

;===================================================================================================

ROUTINE_80D056:
|80D056| JSL ROUTINE_83D288
|80D05A| JSL ROUTINE_8793A7
|80D05E| RTS

;===================================================================================================

ROUTINE_80D05F:
|80D05F| JSL ROUTINE_82C7B1
|80D063| RTS

;===================================================================================================

ROUTINE_80D064:
|80D064| JSL ROUTINE_88CC3D
|80D068| JSL ROUTINE_88C69A
|80D06C| REP #$20
|80D06E| SEP #$10
|80D070| LDA.b $AD
|80D072| LDX.w $0691
|80D075| BEQ CODE_80D079

|80D077| ORA.b $AF

CODE_80D079:
|80D079| BIT.w #$1000
|80D07C| BEQ CODE_80D08C

|80D07E| LDA.w #$0002
|80D081| STA.l $000106
|80D085| SEP #$20
|80D087| LDA.b #$02
|80D089| STA.w $0804

CODE_80D08C:
|80D08C| RTS

;===================================================================================================

ROUTINE_80D08D:
|80D08D| REP #$20
|80D08F| LDA.b $A5
|80D091| BIT.w #$2000
|80D094| BEQ CODE_80D09D

|80D096| LDA.b $AD
|80D098| BIT.w #$1000
|80D09B| BNE CODE_80D0AB

CODE_80D09D:
|80D09D| LDA.b $A5
|80D09F| BIT.w #$1000
|80D0A2| BEQ CODE_80D0CB

|80D0A4| LDA.b $AD
|80D0A6| BIT.w #$2000
|80D0A9| BEQ CODE_80D0CB

CODE_80D0AB:
|80D0AB| LDA.w #$0002
|80D0AE| STA.l $000106
|80D0B2| LDA.w #$FFFF
|80D0B5| STA.l $000102
|80D0B9| LDA.w #$0000
|80D0BC| STA.w $0800
|80D0BF| LDA.w #$0002
|80D0C2| STA.w $0802
|80D0C5| JSL ROUTINE_80857D
|80D0C9| SEC
|80D0CA| RTS

CODE_80D0CB:
|80D0CB| CLC
|80D0CC| RTS

;===================================================================================================

ROUTINE_80D0CD:
|80D0CD| SEP #$30
|80D0CF| LDA.w $0693
|80D0D2| ORA.w $0695
|80D0D5| BNE CODE_80D0FB

|80D0D7| REP #$20
|80D0D9| LDA.b $AD
|80D0DB| LDX.w $0691
|80D0DE| BEQ CODE_80D0E2

|80D0E0| ORA.b $AF

CODE_80D0E2:
|80D0E2| BIT.w #$1000
|80D0E5| BEQ CODE_80D0FB

|80D0E7| LDA.w #$0001
|80D0EA| STA.l $000106
|80D0EE| SEP #$20
|80D0F0| LDA.b #$03
|80D0F2| JSL ROUTINE_80D4AE
|80D0F6| LDA.b #$0F
|80D0F8| STA.w $0804

CODE_80D0FB:
|80D0FB| RTS

;===================================================================================================

ROUTINE_80D0FC:
|80D0FC| JSL ROUTINE_80D4DA
|80D100| REP #$30
|80D102| PHB
|80D103| LDX.w #Graphics_9FD800
|80D106| LDY.w #$5000
|80D109| LDA.w #$03FF
|80D10C| MVN $7E,$9F
|80D10F| PLB
|80D110| JSR ROUTINE_80D3A0
|80D113| STZ.w $12F3
|80D116| STZ.w $12F7
|80D119| STZ.w $12FB
|80D11C| STZ.w $12FF
|80D11F| SEP #$20
|80D121| STZ.w $12F1
|80D124| STZ.w $12F2
|80D127| STZ.w $12F6
|80D12A| STZ.w $12F9
|80D12D| STZ.w $12FA
|80D130| STZ.w $12FD
|80D133| STZ.w $12FE
|80D136| LDA.b #$04
|80D138| STA.w $12F5

ROUTINE_80D13B:
|80D13B| SEP #$30
|80D13D| LDA.b #$01
|80D13F| JSL ROUTINE_80D4AE
|80D143| DEC.w $12F2
|80D146| BPL CODE_80D192

|80D148| LDA.w $12E7
|80D14B| ASL A
|80D14C| ASL A
|80D14D| ASL A
|80D14E| ADC.w $12F1
|80D151| TAX
|80D152| LDA.l UNREACH_80D2AD,X
|80D156| STA.w $12F2
|80D159| LDA.l UNREACH_80D2E5,X
|80D15D| STA.w $12F3
|80D160| STZ.w $12F4
|80D163| LDA.w $12F1
|80D166| CLC
|80D167| ADC.b #$01
|80D169| AND.b #$07
|80D16B| STA.w $12F1
|80D16E| REP #$30
|80D170| PHB
|80D171| LDY.w $12F3
|80D174| LDA.w UNREACH_80D263,Y
|80D177| STA.b $12
|80D179| ORA.w #$0040
|80D17C| TAX
|80D17D| LDY.w #$5200
|80D180| LDA.w #$003F
|80D183| MVN $7E,$9F
|80D186| LDX.b $12
|80D188| LDY.w #$5000
|80D18B| LDA.w #$003F
|80D18E| MVN $7E,$9F
|80D191| PLB

CODE_80D192:
|80D192| SEP #$30
|80D194| DEC.w $12F6
|80D197| BPL CODE_80D1E6

|80D199| LDA.w $12E9
|80D19C| ASL A
|80D19D| ASL A
|80D19E| ASL A
|80D19F| ADC.w $12F5
|80D1A2| TAX
|80D1A3| LDA.l UNREACH_80D2AD,X
|80D1A7| STA.w $12F6
|80D1AA| LDA.l UNREACH_80D2E5,X
|80D1AE| STA.w $12F7
|80D1B1| STZ.w $12F8
|80D1B4| LDA.w $12F5
|80D1B7| CLC
|80D1B8| ADC.b #$01
|80D1BA| AND.b #$07
|80D1BC| STA.w $12F5
|80D1BF| REP #$30
|80D1C1| PHB
|80D1C2| LDY.w $12F7
|80D1C5| LDA.w UNREACH_80D263,Y
|80D1C8| ORA.w #$0080
|80D1CB| STA.b $12
|80D1CD| ORA.w #$0040
|80D1D0| TAX
|80D1D1| LDY.w #$5240
|80D1D4| LDA.w #$003F
|80D1D7| MVN $7E,$9F
|80D1DA| LDX.b $12
|80D1DC| LDY.w #$5040
|80D1DF| LDA.w #$003F
|80D1E2| MVN $7E,$9F
|80D1E5| PLB

CODE_80D1E6:
|80D1E6| SEP #$30
|80D1E8| LDA.w $12FA
|80D1EB| BPL CODE_80D219

|80D1ED| LDX.w $12F9
|80D1F0| LDA.b #$08
|80D1F2| STA.w $12FA
|80D1F5| LDA.l UNREACH_80D321,X
|80D1F9| STA.w $12FB
|80D1FC| STZ.w $12FC
|80D1FF| INX
|80D200| TXA
|80D201| AND.b #$01
|80D203| STA.w $12F9
|80D206| REP #$30
|80D208| PHB
|80D209| LDY.w $12FB
|80D20C| LDX.w UNREACH_80D31D,Y
|80D20F| LDY.w #$5100
|80D212| LDA.w #$007F
|80D215| MVN $7E,$9F
|80D218| PLB

CODE_80D219:
|80D219| SEP #$30
|80D21B| DEC.w $12FE
|80D21E| BPL CODE_80D262

|80D220| LDX.w $12FD
|80D223| LDA.l UNREACH_80D32D,X
|80D227| STA.w $12FE
|80D22A| LDA.l UNREACH_80D332,X
|80D22E| STA.w $12FF
|80D231| STZ.w $1300
|80D234| INX
|80D235| CPX.b #$05
|80D237| BCC CODE_80D23B

|80D239| LDX.b #$00

CODE_80D23B:
|80D23B| STX.w $12FD
|80D23E| REP #$30
|80D240| PHB
|80D241| LDY.w $12FF
|80D244| LDA.w UNREACH_80D323,Y
|80D247| STA.b $12
|80D249| ORA.w #$0200
|80D24C| TAX
|80D24D| LDY.w #$5380
|80D250| LDA.w #$007F
|80D253| MVN $7E,$9F
|80D256| LDX.b $12
|80D258| LDY.w #$5180
|80D25B| LDA.w #$007F
|80D25E| MVN $7E,$9F
|80D261| PLB

CODE_80D262:
|80D262| RTS

UNREACH_80D263:
|80D263| db $00,$80,$00,$82,$00,$84,$00,$86
|80D26B| db $00,$88,$00,$81,$00,$83,$00,$85
|80D273| db $00,$87,$00,$89,$00,$8A,$00,$8C
|80D27B| db $00,$8E,$00,$90,$00,$92,$00,$A0
|80D283| db $00,$A2,$00,$A4,$00,$A6,$00,$A8
|80D28B| db $00,$AA,$00,$AC,$00,$94,$00,$96
|80D293| db $00,$98,$00,$9A,$00,$9C,$00,$95
|80D29B| db $00,$97,$00,$99,$00,$9B,$00,$9D
|80D2A3| db $00,$8B,$00,$8D,$00,$8F,$00,$91
|80D2AB| db $00,$93

UNREACH_80D2AD:
|80D2AD| db $08,$08,$08,$08,$08,$08,$08,$08
|80D2B5| db $06,$06,$05,$04,$03,$04,$05,$06
|80D2BD| db $08,$08,$08,$08,$08,$08,$08,$08
|80D2C5| db $16,$06,$06,$06,$16,$06,$06,$06
|80D2CD| db $08,$08,$08,$08,$08,$08,$08,$08
|80D2D5| db $07,$07,$07,$07,$07,$07,$07,$07
|80D2DD| db $16,$06,$06,$06,$16,$06,$06,$06

UNREACH_80D2E5:
|80D2E5| db $00,$02,$04,$06,$08,$06,$04,$02
|80D2ED| db $0A,$0C,$0E,$10,$12,$10,$0E,$0C
|80D2F5| db $14,$16,$18,$1A,$1C,$1A,$18,$16
|80D2FD| db $1E,$20,$22,$24,$26,$28,$22,$2A
|80D305| db $2C,$2E,$30,$32,$34,$2E,$30,$32
|80D30D| db $36,$38,$3A,$3C,$3E,$3C,$3A,$38
|80D315| db $40,$42,$44,$46,$48,$42,$44,$46

UNREACH_80D31D:
|80D31D| db $00,$9E,$80,$9E

UNREACH_80D321:
|80D321| db $00,$02

UNREACH_80D323:
|80D323| db $80,$D9,$00,$A9,$80,$A9,$00,$AD
|80D32B| db $80,$AD

UNREACH_80D32D:
|80D32D| db $60,$04,$04,$04,$04

UNREACH_80D332:
|80D332| db $00,$02,$04,$06,$08

;===================================================================================================

ROUTINE_80D337:
|80D337| SEP #$30
|80D339| LDX.w $0200
|80D33C| LDA.b #$02
|80D33E| STA.w $0140,X
|80D341| STA.w $0149,X
|80D344| LDA.b #$9F
|80D346| STA.w $0143,X
|80D349| STA.w $014C,X
|80D34C| LDA.b #$80
|80D34E| STA.w $0146,X
|80D351| STA.w $014F,X
|80D354| LDA.w $12E9
|80D357| ASL A
|80D358| PHA
|80D359| LDA.w $12E7
|80D35C| ASL A
|80D35D| TAY
|80D35E| REP #$20
|80D360| LDA.w UNREACH_80D392,Y
|80D363| STA.w $0141,X
|80D366| PLY
|80D367| LDA.w UNREACH_80D392,Y
|80D36A| ORA.w #$0100
|80D36D| STA.w $014A,X
|80D370| LDA.w #$0100
|80D373| STA.w $0144,X
|80D376| STA.w $014D,X
|80D379| LDA.w #$0A00
|80D37C| STA.w $0147,X
|80D37F| LDA.w #$0B00
|80D382| STA.w $0150,X
|80D385| SEP #$20
|80D387| TXA
|80D388| CLC
|80D389| ADC.b #$12
|80D38B| STA.w $0200
|80D38E| STZ.w $0152,X
|80D391| RTS

UNREACH_80D392:
|80D392| db $00,$B0,$00,$B2,$00,$B4,$00,$BC
|80D39A| db $00,$B8,$00,$BA,$00,$B6

;===================================================================================================

ROUTINE_80D3A0:
|80D3A0| PHP
|80D3A1| PHB
|80D3A2| PHK
|80D3A3| PLB
|80D3A4| REP #$30
|80D3A6| LDA.w $12E7
|80D3A9| ASL A
|80D3AA| TAY
|80D3AB| LDA.w DATA16_80D3F6,Y
|80D3AE| STA.b $12
|80D3B0| ORA.w #$0040
|80D3B3| STA.b $14
|80D3B5| LDA.w $12E9
|80D3B8| ASL A
|80D3B9| TAY
|80D3BA| LDA.w DATA16_80D3F6,Y
|80D3BD| ORA.w #$0200
|80D3C0| STA.b $16
|80D3C2| ORA.w #$0040
|80D3C5| STA.b $18
|80D3C7| LDX.b $12
|80D3C9| LDY.w #$5080
|80D3CC| LDA.w #$003F
|80D3CF| MVN $7E,$9F
|80D3D2| LDX.b $14
|80D3D4| LDY.w #$5280
|80D3D7| LDA.w #$003F
|80D3DA| MVN $7E,$9F
|80D3DD| LDX.b $16
|80D3DF| LDY.w #$50C0
|80D3E2| LDA.w #$003F
|80D3E5| MVN $7E,$9F
|80D3E8| LDX.b $18
|80D3EA| LDY.w #$52C0
|80D3ED| LDA.w #$003F
|80D3F0| MVN $7E,$9F
|80D3F3| PLB
|80D3F4| PLP
|80D3F5| RTS

DATA16_80D3F6:
|80D3F6| dw $E000,$E080,$E100,$E500
|80D3FE| dw $E400,$E480,$E180

;===================================================================================================

ROUTINE_80D404:
|80D404| PHP
|80D405| PHB
|80D406| PHK
|80D407| PLB
|80D408| LDA.b #$02
|80D40A| JSL ROUTINE_80D4AE
|80D40E| SEP #$30
|80D410| LDX.w $11E7
|80D413| LDA.l UNREACH_80D4A9,X
|80D417| STA.w $11E6
|80D41A| BEQ CODE_80D496

|80D41C| REP #$30
|80D41E| PHB
|80D41F| LDA.w $11E7
|80D422| ASL A
|80D423| TAX
|80D424| LDA.l UNREACH_80D499,X
|80D428| STA.b $26
|80D42A| ORA.w #$0200
|80D42D| STA.b $28
|80D42F| LDA.l UNREACH_80D4A1,X
|80D433| STA.b $2A
|80D435| ORA.w #$0200
|80D438| STA.b $2C
|80D43A| LDX.b $26
|80D43C| LDY.w #$5100
|80D43F| LDA.w #$003F
|80D442| MVN $7E,$9F
|80D445| LDX.b $28
|80D447| LDY.w #$5300
|80D44A| LDA.w #$003F
|80D44D| MVN $7E,$9F
|80D450| LDX.b $2A
|80D452| LDY.w #$5140
|80D455| LDA.w #$003F
|80D458| MVN $7E,$9F
|80D45B| LDX.b $2C
|80D45D| LDY.w #$5340
|80D460| LDA.w #$003F
|80D463| MVN $7E,$9F
|80D466| LDX.b $26
|80D468| LDY.w #$5180
|80D46B| LDA.w #$003F
|80D46E| MVN $7E,$9F
|80D471| LDX.b $28
|80D473| LDY.w #$5380
|80D476| LDA.w #$003F
|80D479| MVN $7E,$9F
|80D47C| LDX.b $2A
|80D47E| LDY.w #$51C0
|80D481| LDA.w #$003F
|80D484| MVN $7E,$9F
|80D487| LDX.b $2C
|80D489| LDY.w #$53C0
|80D48C| LDA.w #$003F
|80D48F| MVN $7E,$9F
|80D492| PLB
|80D493| INC.w $11E7

CODE_80D496:
|80D496| PLB
|80D497| PLP
|80D498| RTL

UNREACH_80D499:
|80D499| db $00,$A1,$40,$A1,$80,$A1,$C0,$A1

UNREACH_80D4A1:
|80D4A1| db $00,$A5,$40,$A5,$80,$A5,$C0,$A5

UNREACH_80D4A9:
|80D4A9| db $06,$06,$06,$06,$00

;===================================================================================================

ROUTINE_80D4AE:
|80D4AE| PHP
|80D4AF| PHB
|80D4B0| PHK
|80D4B1| PLB
|80D4B2| SEP #$30
|80D4B4| ASL A
|80D4B5| TAX
|80D4B6| JSR.w (PTR16_80D4BC,X)

ROUTINE_80D4B9:
|80D4B9| PLB
|80D4BA| PLP
|80D4BB| RTL

PTR16_80D4BC:
|80D4BC| dw ROUTINE_80D4B9
|80D4BE| dw ROUTINE_80D4E8
|80D4C0| dw ROUTINE_80D51B
|80D4C2| dw ROUTINE_80D54E
|80D4C4| dw ROUTINE_80D581
|80D4C6| dw ROUTINE_80D5B4
|80D4C8| dw ROUTINE_80D5E7
|80D4CA| dw ROUTINE_80D61A
|80D4CC| dw ROUTINE_80D64D
|80D4CE| dw ROUTINE_80D680
|80D4D0| dw ROUTINE_80D6B3
|80D4D2| dw ROUTINE_80D6E6
|80D4D4| dw ROUTINE_80D719
|80D4D6| dw ROUTINE_80D74C
|80D4D8| dw ROUTINE_80D77F

;===================================================================================================

ROUTINE_80D4DA:
|80D4DA| JSR ROUTINE_80D4E8
|80D4DD| REP #$20
|80D4DF| SEP #$10
|80D4E1| LDA.w #$0400
|80D4E4| STA.w $0144,X
|80D4E7| RTL

;===================================================================================================

ROUTINE_80D4E8:
|80D4E8| SEP #$30
|80D4EA| LDX.w $0200
|80D4ED| LDA.b #$02
|80D4EF| STA.w $0140,X
|80D4F2| LDA.b #$7E
|80D4F4| STA.w $0143,X
|80D4F7| LDA.b #$80
|80D4F9| STA.w $0146,X
|80D4FC| STZ.w $0149,X
|80D4FF| TXA
|80D500| CLC
|80D501| ADC.b #$09
|80D503| STA.w $0200
|80D506| REP #$20
|80D508| LDA.w #$5000
|80D50B| STA.w $0141,X
|80D50E| LDA.w #$0300
|80D511| STA.w $0144,X
|80D514| LDA.w #$2000
|80D517| STA.w $0147,X
|80D51A| RTS

;===================================================================================================

ROUTINE_80D51B:
|80D51B| SEP #$30
|80D51D| LDX.w $0200
|80D520| LDA.b #$02
|80D522| STA.w $0140,X
|80D525| LDA.b #$7E
|80D527| STA.w $0143,X
|80D52A| LDA.b #$80
|80D52C| STA.w $0146,X
|80D52F| STZ.w $0149,X
|80D532| TXA
|80D533| CLC
|80D534| ADC.b #$09
|80D536| STA.w $0200
|80D539| REP #$20
|80D53B| LDA.w #$5100
|80D53E| STA.w $0141,X
|80D541| LDA.w #$0300
|80D544| STA.w $0144,X
|80D547| LDA.w #$2080
|80D54A| STA.w $0147,X
|80D54D| RTS

;===================================================================================================

ROUTINE_80D54E:
|80D54E| SEP #$30
|80D550| LDX.w $0200
|80D553| LDA.b #$02
|80D555| STA.w $0140,X
|80D558| LDA.b #$9F
|80D55A| STA.w $0143,X
|80D55D| LDA.b #$80
|80D55F| STA.w $0146,X
|80D562| STZ.w $0149,X
|80D565| TXA
|80D566| CLC
|80D567| ADC.b #$09
|80D569| STA.w $0200
|80D56C| REP #$20
|80D56E| LDA.w #$C000
|80D571| STA.w $0141,X
|80D574| LDA.w #$0400
|80D577| STA.w $0144,X
|80D57A| LDA.w #$2600
|80D57D| STA.w $0147,X
|80D580| RTS

;===================================================================================================

ROUTINE_80D581:
|80D581| SEP #$30
|80D583| LDX.w $0200
|80D586| LDA.b #$02
|80D588| STA.w $0140,X
|80D58B| LDA.b #$9F
|80D58D| STA.w $0143,X
|80D590| LDA.b #$80
|80D592| STA.w $0146,X
|80D595| STZ.w $0149,X
|80D598| TXA
|80D599| CLC
|80D59A| ADC.b #$09
|80D59C| STA.w $0200
|80D59F| REP #$20
|80D5A1| LDA.w #$C400
|80D5A4| STA.w $0141,X
|80D5A7| LDA.w #$0400
|80D5AA| STA.w $0144,X
|80D5AD| LDA.w #$2600
|80D5B0| STA.w $0147,X
|80D5B3| RTS

;===================================================================================================

ROUTINE_80D5B4:
|80D5B4| SEP #$30
|80D5B6| LDX.w $0200
|80D5B9| LDA.b #$02
|80D5BB| STA.w $0140,X
|80D5BE| LDA.b #$9F
|80D5C0| STA.w $0143,X
|80D5C3| LDA.b #$80
|80D5C5| STA.w $0146,X
|80D5C8| STZ.w $0149,X
|80D5CB| TXA
|80D5CC| CLC
|80D5CD| ADC.b #$09
|80D5CF| STA.w $0200
|80D5D2| REP #$20
|80D5D4| LDA.w #$C800
|80D5D7| STA.w $0141,X
|80D5DA| LDA.w #$0400
|80D5DD| STA.w $0144,X
|80D5E0| LDA.w #$2600
|80D5E3| STA.w $0147,X
|80D5E6| RTS

;===================================================================================================

ROUTINE_80D5E7:
|80D5E7| SEP #$30
|80D5E9| LDX.w $0200
|80D5EC| LDA.b #$02
|80D5EE| STA.w $0140,X
|80D5F1| LDA.b #$9F
|80D5F3| STA.w $0143,X
|80D5F6| LDA.b #$80
|80D5F8| STA.w $0146,X
|80D5FB| STZ.w $0149,X
|80D5FE| TXA
|80D5FF| CLC
|80D600| ADC.b #$09
|80D602| STA.w $0200
|80D605| REP #$20
|80D607| LDA.w #$CC00
|80D60A| STA.w $0141,X
|80D60D| LDA.w #$0400
|80D610| STA.w $0144,X
|80D613| LDA.w #$2600
|80D616| STA.w $0147,X
|80D619| RTS

;===================================================================================================

ROUTINE_80D61A:
|80D61A| SEP #$30
|80D61C| LDX.w $0200
|80D61F| LDA.b #$02
|80D621| STA.w $0140,X
|80D624| LDA.b #$9F
|80D626| STA.w $0143,X
|80D629| LDA.b #$80
|80D62B| STA.w $0146,X
|80D62E| STZ.w $0149,X
|80D631| TXA
|80D632| CLC
|80D633| ADC.b #$09
|80D635| STA.w $0200
|80D638| REP #$20
|80D63A| LDA.w #$D000
|80D63D| STA.w $0141,X
|80D640| LDA.w #$0400
|80D643| STA.w $0144,X
|80D646| LDA.w #$2600
|80D649| STA.w $0147,X
|80D64C| RTS

;===================================================================================================

ROUTINE_80D64D:
|80D64D| SEP #$30
|80D64F| LDX.w $0200
|80D652| LDA.b #$02
|80D654| STA.w $0140,X
|80D657| LDA.b #$9F
|80D659| STA.w $0143,X
|80D65C| LDA.b #$80
|80D65E| STA.w $0146,X
|80D661| STZ.w $0149,X
|80D664| TXA
|80D665| CLC
|80D666| ADC.b #$09
|80D668| STA.w $0200
|80D66B| REP #$20
|80D66D| LDA.w #$E800
|80D670| STA.w $0141,X
|80D673| LDA.w #$0800
|80D676| STA.w $0144,X
|80D679| LDA.w #$2000
|80D67C| STA.w $0147,X
|80D67F| RTS

;===================================================================================================

ROUTINE_80D680:
|80D680| SEP #$30
|80D682| LDX.w $0200
|80D685| LDA.b #$02
|80D687| STA.w $0140,X
|80D68A| LDA.b #$9F
|80D68C| STA.w $0143,X
|80D68F| LDA.b #$80
|80D691| STA.w $0146,X
|80D694| STZ.w $0149,X
|80D697| TXA
|80D698| CLC
|80D699| ADC.b #$09
|80D69B| STA.w $0200
|80D69E| REP #$20
|80D6A0| LDA.w #$F000
|80D6A3| STA.w $0141,X
|80D6A6| LDA.w #$0400
|80D6A9| STA.w $0144,X
|80D6AC| LDA.w #$2400
|80D6AF| STA.w $0147,X
|80D6B2| RTS

;===================================================================================================

ROUTINE_80D6B3:
|80D6B3| SEP #$30
|80D6B5| LDX.w $0200
|80D6B8| LDA.b #$02
|80D6BA| STA.w $0140,X
|80D6BD| LDA.b #$9F
|80D6BF| STA.w $0143,X
|80D6C2| LDA.b #$80
|80D6C4| STA.w $0146,X
|80D6C7| STZ.w $0149,X
|80D6CA| TXA
|80D6CB| CLC
|80D6CC| ADC.b #$09
|80D6CE| STA.w $0200
|80D6D1| REP #$20
|80D6D3| LDA.w #$F400
|80D6D6| STA.w $0141,X
|80D6D9| LDA.w #$0400
|80D6DC| STA.w $0144,X
|80D6DF| LDA.w #$2400
|80D6E2| STA.w $0147,X
|80D6E5| RTS

;===================================================================================================

ROUTINE_80D6E6:
|80D6E6| SEP #$30
|80D6E8| LDX.w $0200
|80D6EB| LDA.b #$02
|80D6ED| STA.w $0140,X
|80D6F0| LDA.b #$9F
|80D6F2| STA.w $0143,X
|80D6F5| LDA.b #$80
|80D6F7| STA.w $0146,X
|80D6FA| STZ.w $0149,X
|80D6FD| TXA
|80D6FE| CLC
|80D6FF| ADC.b #$09
|80D701| STA.w $0200
|80D704| REP #$20
|80D706| LDA.w #$F800
|80D709| STA.w $0141,X
|80D70C| LDA.w #$0400
|80D70F| STA.w $0144,X
|80D712| LDA.w #$2400
|80D715| STA.w $0147,X
|80D718| RTS

;===================================================================================================

ROUTINE_80D719:
|80D719| SEP #$30
|80D71B| LDX.w $0200
|80D71E| LDA.b #$02
|80D720| STA.w $0140,X
|80D723| LDA.b #$9F
|80D725| STA.w $0143,X
|80D728| LDA.b #$80
|80D72A| STA.w $0146,X
|80D72D| STZ.w $0149,X
|80D730| TXA
|80D731| CLC
|80D732| ADC.b #$09
|80D734| STA.w $0200
|80D737| REP #$20
|80D739| LDA.w #$FC00
|80D73C| STA.w $0141,X
|80D73F| LDA.w #$0400
|80D742| STA.w $0144,X
|80D745| LDA.w #$2400
|80D748| STA.w $0147,X
|80D74B| RTS

;===================================================================================================

ROUTINE_80D74C:
|80D74C| SEP #$30
|80D74E| LDX.w $0200
|80D751| LDA.b #$02
|80D753| STA.w $0140,X
|80D756| LDA.b #$9F
|80D758| STA.w $0143,X
|80D75B| LDA.b #$80
|80D75D| STA.w $0146,X
|80D760| STZ.w $0149,X
|80D763| TXA
|80D764| CLC
|80D765| ADC.b #$09
|80D767| STA.w $0200
|80D76A| REP #$20
|80D76C| LDA.w #$DC00
|80D76F| STA.w $0141,X
|80D772| LDA.w #$0400
|80D775| STA.w $0144,X
|80D778| LDA.w #$2400
|80D77B| STA.w $0147,X
|80D77E| RTS

;===================================================================================================

ROUTINE_80D77F:
|80D77F| SEP #$30
|80D781| LDX.w $0200
|80D784| LDA.b #$02
|80D786| STA.w $0140,X
|80D789| LDA.b #$7F
|80D78B| STA.w $0143,X
|80D78E| LDA.b #$80
|80D790| STA.w $0146,X
|80D793| STZ.w $0149,X
|80D796| TXA
|80D797| CLC
|80D798| ADC.b #$09
|80D79A| STA.w $0200
|80D79D| REP #$20
|80D79F| LDA.w #$E400
|80D7A2| STA.w $0141,X
|80D7A5| LDA.w #$0800
|80D7A8| STA.w $0144,X
|80D7AB| LDA.w #$2200
|80D7AE| STA.w $0147,X
|80D7B1| RTS

;===================================================================================================
; FREE ROM
;===================================================================================================

padbyte $FF : pad $80FFB0

;===================================================================================================

InternalROMHeader
|80FFB0| db "01"///enc:ascii
|80FFB2| db "65  "///enc:ascii

|80FFB6| db $00, $00, $00, $00, $00, $00, $00, $00
|80FFBE| db $00, $00

|80FFC0| db "WARIO'S WOODS        "///enc:ascii

|80FFD5| db $30 ; ROM mapping: lorom, fastrom
|80FFD6| db $02 ; Cartridge: ROM+RAM+battery
|80FFD7| db $0A ; ROM size: 1MB
|80FFD8| db $03 ; RAM size: 8kB

|80FFD9| db $01 ; Region: USA (U)
|80FFDA| db $33 ; Header type: v3
|80FFDB| db $00 ; Version: 1.0

|80FFDC| dw $BDB9 ; complement
|80FFDE| dw $4246 ; checksum

|80FFE0| dw $FFFF
|80FFE2| dw $FFFF
|80FFE4| dw Interrupt_COP
|80FFE6| dw Interrupt_BRK
|80FFE8| dw $FFFF
|80FFEA| dw Interrupt_NMI
|80FFEC| dw $FFFF
|80FFEE| dw Interrupt_IRQ

|80FFF0| dw $FFFF
|80FFF2| dw $FFFF
|80FFF4| dw $FFFF
|80FFF6| dw $FFFF
|80FFF8| dw $FFFF
|80FFFA| dw $FFFF
|80FFFC| dw Reset
|80FFFE| dw $FFFF

;===================================================================================================
