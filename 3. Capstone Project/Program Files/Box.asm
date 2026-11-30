 // Box.asm - Interactive Box Drawing Program
// Course: ETCCNT301 - Nand to Tetris I (Capstone Project)
// Student: Jitesh Kumar | Roll No: 2501010180 | K = 80
//
// Personalized Box Geometry:
//   Starting Row   = K = 80
//   Height         = 20 pixels (rows 80..99)
//   Width          = 16 * ((80 % 4) + 1) = 16 pixels (1 word/row)
//   Start Address  = SCREEN (16384) + 32 * 80 = 18944

(MAIN_LOOP)
    @KBD
    D=M
    @CLEAR_BOX
    D;JEQ           // If KBD == 0 (no key pressed), clear the box

(DRAW_BOX)
    @fill_val
    M=-1            // -1 (0xFFFF) sets 16 consecutive pixels to black
    @FILL_BOX
    0;JMP

(CLEAR_BOX)
    @fill_val
    M=0             // 0 (0x0000) sets 16 consecutive pixels to white

(FILL_BOX)
    @18944          // Row 80 start address: 16384 + 32 * 80 = 18944
    D=A
    @row_addr
    M=D

    @20             // BOX_HEIGHT = 20 rows
    D=A
    @row_count
    M=D

(ROW_LOOP)
    @row_count
    D=M
    @MAIN_LOOP
    D;JEQ           // All 20 rows processed -> return to keyboard monitor

    @row_addr
    D=M
    @col_addr
    M=D             // Start at left edge of current row

    @1              // Words per row = (80 % 4) + 1 = 1 (16 pixels)
    D=A
    @col_count
    M=D

(COL_LOOP)
    @col_count
    D=M
    @NEXT_ROW
    D;JEQ           // All 1 word in current row written -> advance row

    @fill_val
    D=M
    @col_addr
    A=M
    M=D             // Write -1 (black) or 0 (white) to screen word

    @col_addr
    M=M+1           // Move to next 16-pixel word in row

    @col_count
    M=M-1
    @COL_LOOP
    0;JMP

(NEXT_ROW)
    @32
    D=A
    @row_addr
    M=D+M           // Next row is +32 words away in Hack screen memory

    @row_count
    M=M-1
    @ROW_LOOP
    0;JMP
