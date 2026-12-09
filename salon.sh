#! /bin/bash

PSQL="psql --username=freecodecamp --dbname=salon -t --no-align -c"

echo -e "\n ~~~~~ MY SALON ~~~~~\n"
echo -e "Welcome to My Salon, how can I help you?\n"

MAIN_MENU() {
  if [[ $1 ]]
  then
    echo -e "\nI could not find that service. What would you like today?"
  fi

  SERVICES=$($PSQL "SELECT service_id, name FROM services ORDER BY service_id")
  echo "$SERVICES" | while IFS='|' read SERVICE_ID SERVICE_NAME
  do
    echo "$SERVICE_ID) $SERVICE_NAME"
  done

  read SERVICE_ID_SELECTED

  if [[ ! $SERVICE_ID_SELECTED =~ ^[0-9]+$ ]]
  then
    MAIN_MENU "invalid"
    return
  fi

  SERVICE=$($PSQL "SELECT name FROM services WHERE service_id=$SERVICE_ID_SELECTED")
  if [[ -z $SERVICE ]]
  then
    MAIN_MENU "invalid"
    return
  fi
}

MAIN_MENU

echo -e "\nWhat's your phone number?"
read CUSTOMER_PHONE

PHONE_ESCAPED=$(sed "s/'/''/g" <<< "$CUSTOMER_PHONE")
CUSTOMER_NAME=$($PSQL "SELECT name FROM customers WHERE phone='$PHONE_ESCAPED'")

if [[ -z $CUSTOMER_NAME ]]
then
  echo -e "\nI don't have a record for that phone number, what's your name?"
  read CUSTOMER_NAME

  NAME_ESCAPED=$(sed "s/'/''/g" <<< "$CUSTOMER_NAME")
  $PSQL "INSERT INTO customers(phone, name) VALUES('$PHONE_ESCAPED', '$NAME_ESCAPED')" > /dev/null
fi

echo -e "\nWhat time would you like your $SERVICE, $CUSTOMER_NAME?"
read SERVICE_TIME

CUSTOMER_ID=$($PSQL "SELECT customer_id FROM customers WHERE phone='$PHONE_ESCAPED'")
TIME_ESCAPED=$(sed "s/'/''/g" <<< "$SERVICE_TIME")
$PSQL "INSERT INTO appointments(customer_id, service_id, time) VALUES($CUSTOMER_ID, $SERVICE_ID_SELECTED, '$TIME_ESCAPED')" > /dev/null

echo -e "\nI have put you down for a $SERVICE at $SERVICE_TIME, $CUSTOMER_NAME."
