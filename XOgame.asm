.data
board:      .asciiz "123456789"
msgX:       .asciiz "\nPlayer X, enter position (1-9): "
msgO:       .asciiz "\nPlayer O, enter position (1-9): "
msgInvalid: .asciiz "Invalid move. Try again.\n"
msgWinX:    .asciiz "\nPlayer X wins!\n"
msgWinO:    .asciiz "\nPlayer O wins!\n"
msgDraw:    .asciiz "\nIt's a draw!\n"
newline:    .asciiz "\n"

.text
.globl main

main:
    li $s0, 0      # turn: 0 = X, 1 = O
    li $s1, 0      # move counter

game_loop:
    # Print board
    li $t0, 0
print_board:
    lb $a0, board($t0)
    li $v0, 11
    syscall

    addi $t0, $t0, 1
    li $t1, 3
    divu $t0, $t1
    mfhi $t2
    beqz $t2, print_newline
    j continue_print
print_newline:
    li $v0, 4
    la $a0, newline
    syscall
continue_print:
    li $t3, 9
    blt $t0, $t3, print_board

    # Prompt player
    beq $s0, 0, promptX
promptO:
    li $v0, 4
    la $a0, msgO
    syscall
    j get_input
promptX:
    li $v0, 4
    la $a0, msgX
    syscall

get_input:
    li $v0, 5
    syscall
    move $t4, $v0       # position input
    li $t5, 1
    li $t6, 9
    blt $t4, $t5, invalid_move
    bgt $t4, $t6, invalid_move

    addi $t4, $t4, -1   # convert to 0-based index
    lb $t7, board($t4)
    li $t8, 'X'
    li $t9, 'O'
    beq $t7, $t8, invalid_move
    beq $t7, $t9, invalid_move

    # Make move
    beq $s0, 0, moveX
moveO:
    li $t8, 'O'
    sb $t8, board($t4)
    li $s0, 0
    addi $s1, $s1, 1
    j check_winner
moveX:
    li $t9, 'X'
    sb $t9, board($t4)
    li $s0, 1
    addi $s1, $s1, 1

check_winner:
    # Check rows
    li $t0, 0
check_rows:
    lb $t1, board($t0)
    addi $t2, $t0, 1
    lb $t2, board($t2)
    addi $t3, $t0, 2
    lb $t3, board($t3)
    beq $t1, $t2, row_check2
    j next_row
row_check2:
    beq $t1, $t3, win_check
next_row:
    addi $t0, $t0, 3
    li $t4, 9
    blt $t0, $t4, check_rows

    # Check columns
    li $t0, 0
check_cols:
    lb $t1, board($t0)
    addi $t2, $t0, 3
    lb $t2, board($t2)
    addi $t3, $t0, 6
    lb $t3, board($t3)
    beq $t1, $t2, col_check2
    j next_col
col_check2:
    beq $t1, $t3, win_check
next_col:
    addi $t0, $t0, 1
    li $t4, 3
    blt $t0, $t4, check_cols

# Diagonal 1: positions 0, 4, 8
li $t0, 0
lb $t1, board($t0)

li $t0, 4
lb $t2, board($t0)

li $t0, 8
lb $t3, board($t0)

beq $t1, $t2, diag1_check
j diag2

diag1_check:
beq $t1, $t3, win_check

# Diagonal 2: positions 2, 4, 6
diag2:
li $t0, 2
lb $t1, board($t0)

li $t0, 4
lb $t2, board($t0)

li $t0, 6
lb $t3, board($t0)

beq $t1, $t2, diag2_check
j check_draw

diag2_check:
beq $t1, $t3, win_check


check_draw:
    li $t0, 9
    beq $s1, $t0, draw
    j game_loop

win_check:
    li $v0, 4
    beq $t1, 'X', winX
    beq $t1, 'O', winO

draw:
    la $a0, msgDraw
    li $v0, 4
    syscall
    li $v0, 10
    syscall

winX:
    la $a0, msgWinX
    li $v0, 4
    syscall
    li $v0, 10
    syscall

winO:
    la $a0, msgWinO
    li $v0, 4
    syscall
    li $v0, 10
    syscall

invalid_move:
    li $v0, 4
    la $a0, msgInvalid
    syscall
    j game_loop
