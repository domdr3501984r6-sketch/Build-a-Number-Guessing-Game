#!/bin/bash
PSQL="psql --username=freecodecamp --dbname=number_guess -t --no-align -c"
echo -e "Enter your username:"
read USER_NAME
while [[ -z $USER_NAME ]]
do
  echo "Username cannot be empty. Please enter your username:"
  read USER_NAME
done
# get user from database
USER_INFO=$($PSQL "SELECT player_id, name FROM players WHERE name = '$USER_NAME'")
# # if user is found
if [[ -n $USER_INFO ]]
then
  PLAYER_ID=$(echo $USER_INFO | cut -d '|' -f 1)
  GAMES_DATA=$($PSQL "SELECT COUNT(*), MIN(guesses) FROM games WHERE player_id = $PLAYER_ID")
  GAMES_PLAYED=$(echo $GAMES_DATA | cut -d '|' -f 1)
  BEST_GAME=$(echo $GAMES_DATA | cut -d '|' -f 2)
  echo "Welcome back, $USER_NAME! You have played $GAMES_PLAYED games, and your best game took $BEST_GAME guesses."
else
  echo "Welcome, $USER_NAME! It looks like this is your first time here."
  PLAYER_ID=$($PSQL "INSERT INTO players(name) VALUES('$USER_NAME')")
  PLAYER_ID=$($PSQL "SELECT player_id FROM players WHERE name='$USER_NAME'")
fi
SECRET_NUMBER=$(( RANDOM % 1000 + 1 ))
COUNTER=0
echo "Guess the secret number between 1 and 1000:"
while true
do
  read NUMBER
  # if input is not a number
  if [[ ! $NUMBER =~ ^[0-9]+$ ]]
  then
    echo "That is not an integer, guess again:"
    continue
  fi

  (( COUNTER++ ))

  if [[ $NUMBER -eq $SECRET_NUMBER ]]
  then
    # player wins this game
    break
  elif [[ $NUMBER -gt $SECRET_NUMBER ]]
  then
    echo "It's lower than that, guess again:"
  elif [[ $NUMBER -lt $SECRET_NUMBER ]]
  then
    echo "It's higher than that, guess again:"
  fi
done

echo "You guessed it in $COUNTER tries. The secret number was $SECRET_NUMBER. Nice job!"
INSERT_GAME_RESULT=$($PSQL "INSERT INTO games(player_id, guesses) VALUES($PLAYER_ID, $COUNTER)")



