#!/usr/bin/env bash
# File: guessinggame.sh

function guess_files {
    local file_count=$(ls -1 | wc -l)
    local user_guess=0

    echo "Welcome to the Guessing Game!"
    echo "Can you guess how many files are in the current directory?"

    while true
    do
        read -p "Enter your guess: " user_guess

        if [[ $user_guess -eq $file_count ]]
        then
            echo "🎉 Congratulations! You guessed correctly!"
            break
        elif [[ $user_guess -lt $file_count ]]
        then
            echo "Too low! Try a higher number."
        else
            echo "Too high! Try a lower number."
        fi
    done
}

guess_files
