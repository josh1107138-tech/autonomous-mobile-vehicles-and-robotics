Integer Tokens
Integer Blocks
Double TokenHeight
Double BlockHeight

Function main
    Motor On
    Power High
    Speed 30
    Accel 30, 30
    SpeedS 500
    AccelS 5000
    Tool 1

    Tokens = 2
    Blocks = 2
    TokenHeight = 6.0
    BlockHeight = 6.0
    Integer TokenID
    Integer BlockID

    Go Retract_Safe

    For TokenID = 2 To 0 Step -1
        Tokens = TokenID
        Pick_Infeed_Token()
        Alignment_Token()
        Place_Tray_Token()
    Next TokenID

    For BlockID = 2 To 0 Step -1
        Blocks = BlockID
        Pick_Infeed_Block()
        Alignment_Block()
        Place_Tray_Block()
    Next BlockID

    Go Retract_Safe
Fend

Function Pick_Infeed_Token
    'Pick Token from Infeed
    Print "Picking Token from Infeed. Token ID = ", Tokens
    Go Infeed_Token +Z(100 + (Tokens * TokenHeight)) CP
    Move Infeed_Token +Z(Tokens * TokenHeight)
    On 8
    Wait .5
    Move Infeed_Token +Z(100 + (Tokens * TokenHeight)) CP
Fend

Function Pick_Infeed_Block
    'Pick Block from Infeed
    Print "Picking Block from Infeed. Block ID = ", Blocks
    Go Infeed_Block +Z(100 + (Blocks * BlockHeight)) CP
    Move Infeed_Block +Z(Blocks * BlockHeight)
    On 8
    Wait .5
    Move Infeed_Block +Z(100 + (Blocks * BlockHeight)) CP
Fend

Function Alignment_Token
    'Alignment Token
    Print "Aligning Token. Token ID = ", Tokens
    Go Align_Token +Z(20) CP
    Move Align_Token +X(5) +Z(5) CP
    Move Align_Token
    Off 8
    Go Align_Token +Z(5) CP
    Move Align_Token
    On 8
    Wait .5
    Move Align_Token +Z(20) CP
Fend

Function Alignment_Block
    'Alignment Block
    Print "Aligning Block. Block ID = ", Blocks
    Go Align_Block +Z(20) CP
    Move Align_Block +X(10) +Y(-6) +Z(5) CP
    Move Align_Block -X(3)
    Off 8
    Wait .5
    Go Align_Block +Z(5) CP
    Move Align_Block
    On 8
    Wait .5
    Move Align_Block +Z(20) CP
Fend

Function Place_Tray_Token
    'Tray Token
    Print "Placing Token in Tray. Tray Position ID = ", Tokens
    Go Tray_Token +Y(30. * (2 - Tokens)) +Z(20) CP
    Move Tray_Token +Y(30. * (2 - Tokens))
    Off 8
    Wait .5
    Move Tray_Token +Y(30. * (2 - Tokens)) +Z(50) CP
Fend

Function Place_Tray_Block
    'Tray Block
    Print "Placing Block in Tray. Block Position ID = ", Blocks
    Go Tray_Block +Y(30. * (2 - Blocks)) +Z(20) CP
    Move Tray_Block +Y(30. * (2 - Blocks))
    Off 8
    Wait .5
    Move Tray_Block +Y(30. * (2 - Blocks)) +Z(50) CP
Fend

