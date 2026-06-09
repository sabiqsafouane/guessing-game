#!/bin/bash

# Function to get the number of files in the current directory
get_file_count() {
    ls -1 | wc -l
}

# Main game function
play_game() {
    local correct_count
    correct_count=$(get_file_count)

    echo "Welcome to the guessing game!"
    echo "How many files are in the current directory?"

    while true; do
        echo -n "Enter your guess: "
        read -r guess

        if ! [[ "$guess" =~ ^[0-9]+$ ]]; then
            echo "Please enter a valid number."
            continue
        fi

        if [ "$guess" -lt "$correct_count" ]; then
            echo "Too low! Try again."
        elif [ "$guess" -gt "$correct_count" ]; then
            echo "Too high! Try again."
        else
            echo "Congratulations! You guessed correctly! There are $correct_count files in the current directory."
            break
        fi
    done
}

# Start the game
play_game
