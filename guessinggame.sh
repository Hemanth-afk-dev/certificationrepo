#!/bin/bash

count_files() {
    ls -1 | wc -l
}

actual=$(count_files)
guess=0

echo "Guess how many files are in the current directory:"

while [[ $guess -ne $actual ]]
do
    read guess

    if [[ $guess -lt $actual ]]
    then
        echo "Too low. Try again:"
    elif [[ $guess -gt $actual ]]
    then
        echo "Too high. Try again:"
    else
        echo "Congratulations! You guessed correctly."
    fi
done