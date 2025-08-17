def print_board(board):
    for i in range(0, 9, 3):
        print(" | ".join(board[i:i+3]))
        if i < 6:
            print("---------")

def check_winner(board, player):
    win_positions = [
        [0, 1, 2],  # rows
        [3, 4, 5],
        [6, 7, 8],
        [0, 3, 6],  # columns
        [1, 4, 7],
        [2, 5, 8],
        [0, 4, 8],  # diagonals
        [2, 4, 6]
    ]
    return any(all(board[i] == player for i in line) for line in win_positions)

def is_draw(board):
    return all(cell in ['X', 'O'] for cell in board)

def main():
    board = [str(i) for i in range(1, 10)]
    current_player = 'X'

    while True:
        print_board(board)
        move = input(f"\nPlayer {current_player}, enter position (1-9): ")

        if not move.isdigit() or not (1 <= int(move) <= 9):
            print("Invalid input. Try again.")
            continue

        pos = int(move) - 1
        if board[pos] in ['X', 'O']:
            print("Cell already taken. Try again.")
            continue

        board[pos] = current_player

        if check_winner(board, current_player):
            print_board(board)
            print(f"\nPlayer {current_player} wins!")
            break

        if is_draw(board):
            print_board(board)
            print("\nIt's a draw!")
            break

        current_player = 'O' if current_player == 'X' else 'X'

if __name__ == "__main__":
    main()
