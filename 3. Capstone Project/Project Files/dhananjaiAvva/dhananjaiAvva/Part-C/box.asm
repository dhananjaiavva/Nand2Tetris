// Capstone Project - Part C
// K = 12
// Start row: K = 12 -> SCREEN (16384) + 32 * 12 = 16768
// Height: 20 rows (rows 12 to 31)
// Width: 16 * ((12 mod 4) + 1) = 16 * (0 + 1) = 16 pixels (1 word from left edge)

(LOOP)
    @KBD
    D=M
    @DRAW
    D;JNE               
    @color
    M=0                 
    @START_BOX
    0;JMP

(DRAW)
    @color
    M=-1

(START_BOX)
    @16768              
    D=A
    @addr
    M=D

    @20                
    D=A
    @count
    M=D

(ROW_LOOP)
    @addr
    A=M
    @color
    D=M
    @addr
    A=M
    M=D

    // Move to next row: addr = addr + 32
    @addr
    D=M
    @32
    D=D+A
    @addr
    M=D

    // Decrement row counter
    @count
    MD=M-1
    @ROW_LOOP
    D;JGT

    @LOOP
    0;JMP