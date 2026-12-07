Integer Tokens
Integer Blocks
Double TokenHeight
Double BlockHeight
Double StackHeight
Double SafeHeight

Function Stack_main
    Tool 1
    Integer I

    TokenHeight = 6.0
    BlockHeight = 6.0
    StackHeight = 0
    SafeHeight = 50

    For I = 4 To 0 Step -1
        Tokens = I
        Blocks = I

        Stack_Pick_Infeed_Token()
        Stack_Place_Stack()

        StackHeight = StackHeight + TokenHeight

        Stack_Pick_Infeed_Block()
        Stack_Place_Stack()

        StackHeight = StackHeight + BlockHeight
    Next I

    Print "Stack Complete"
    Print "Total Height=", StackHeight
Fend

Function Stack_Pick_Infeed_Token
    Go Pick_Token +Z(Tokens * TokenHeight + SafeHeight)
    Move Pick_Token +Z(Tokens * TokenHeight)

    On 8
    Wait .5

    Move Pick_Token +Z(Tokens * TokenHeight + SafeHeight)
Fend

Function Stack_Pick_Infeed_Block
    Go Pick_Block +Z(Blocks * BlockHeight + SafeHeight)
    Move Pick_Block +Z(Blocks * BlockHeight)

    On 8
    Wait .5

    Move Pick_Block +Z(Tokens * TokenHeight + SafeHeight)
Fend

Function Stack_Place_Stack
    Go Stack_Point +Z(StackHeight + SafeHeight)
    Move Stack_Point +Z(StackHeight)

    Off 8
    Wait .5

    Move Stack_Point +Z(StackHeight + SafeHeight)
Fend
