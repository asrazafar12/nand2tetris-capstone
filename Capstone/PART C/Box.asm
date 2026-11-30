
(MAIN_LOOP)
    @KBD
    D=M
    @SET_WHITE
    D;JEQ

    @color
    M=-1
    @START_DRAW
    0;JMP

(SET_WHITE)
    @color
    M=0

(START_DRAW)
    // Roll No. 35
    // Starting row = 35
    // Height = 20 rows
    // Width = 64 pixels = 4 words
    // Starting address = 17504

    @17504
    D=A
    @rowPtr
    M=D

    @20
    D=A
    @rowsLeft
    M=D

(ROW_LOOP)
    @rowsLeft
    D=M
    @MAIN_LOOP
    D;JEQ

    @rowPtr
    D=M
    @wordPtr
    M=D

    // 4 words = 64 pixels
    @4
    D=A
    @colsLeft
    M=D

(COL_LOOP)
    @colsLeft
    D=M
    @NEXT_ROW
    D;JEQ

    // Draw current word
    @color
    D=M
    @wordPtr
    A=M
    M=D

    // Move to next word
    @wordPtr
    M=M+1

    @colsLeft
    M=M-1

    @COL_LOOP
    0;JMP

(NEXT_ROW)
    // Move to next screen row
    @32
    D=A
    @rowPtr
    M=D+M

    // Decrease row count
    @rowsLeft
    M=M-1

    @ROW_LOOP
    0;JMP
