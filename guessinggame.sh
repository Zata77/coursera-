
num_files=$(ls -1 | wc -l)

echo "Welcome to the guessing game!"
echo "Try to guess the number of files in the current directory."


while true; do
    read -p "Enter your guess: " guess


    if ! [[ "$guess" =~ ^[0-9]+$ ]]; then
        echo "Please enter a valid number."
        continue
    fi

    # Compare the guess to the actual number of files
    if (( guess < num_files )); then
        echo "Too low!"
    elif (( guess > num_files )); then
        echo "Too high!"
    else
        echo "Congratulations! You guessed correctly. There are $num_files files in this directory."
        break
    fi
done
 