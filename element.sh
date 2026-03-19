#!/bin/bash
PSQL="psql --username=freecodecamp --dbname=periodic_table -t --no-align -c"


if [[ $1 ]]
then
  # if argument is a number
  if [[ $1 =~ ^[0-9]+$ ]]
  then
    SELECTION_RESULT=$($PSQL "select elements.symbol, elements.name, properties.atomic_mass, properties.melting_point_celsius, properties.boiling_point_celsius, types.type from elements left join properties using(atomic_number) left join types using(type_id) where atomic_number = $1")
    if [[ -z $SELECTION_RESULT ]]
    then
      echo "I could not find that element in the database."
    else
      echo $SELECTION_RESULT | while IFS='|' read SYMBOL NAME MASS MELT BOIL TYPE
      do
        echo -E "The element with atomic number $1 is $NAME ($SYMBOL). It's a $TYPE, with a mass of $MASS amu. $NAME has a melting point of $MELT celsius and a boiling point of $BOIL celsius."
      done
    fi
  # if arguments length is less then 2 characters
  elif [[ ${#1} -le 2 ]]
  then
    SELECTION_RESULT=$($PSQL "select elements.atomic_number, elements.name, properties.atomic_mass, properties.melting_point_celsius, properties.boiling_point_celsius, types.type from elements left join properties using(atomic_number) left join types using(type_id) where symbol = '$1'")
    if [[ -z $SELECTION_RESULT ]]
    then
      echo "I could not find that element in the database."
    else
      echo $SELECTION_RESULT | while IFS='|' read ATOMIC_NUMBER NAME MASS MELT BOIL TYPE
      do
        echo -E "The element with atomic number $ATOMIC_NUMBER is $NAME ($1). It's a $TYPE, with a mass of $MASS amu. $NAME has a melting point of $MELT celsius and a boiling point of $BOIL celsius."
      done
    fi
  else
    # if not one of the above
    SELECTION_RESULT=$($PSQL "select elements.atomic_number, elements.symbol, properties.atomic_mass, properties.melting_point_celsius, properties.boiling_point_celsius, types.type from elements left join properties using(atomic_number) left join types using(type_id) where name = '$1'")
    if [[ -z $SELECTION_RESULT ]]
    then
      echo "I could not find that element in the database."
    else
      echo $SELECTION_RESULT | while IFS='|' read ATOMIC_NUMBER SYMBOL MASS MELT BOIL TYPE
      do
        echo -E "The element with atomic number $ATOMIC_NUMBER is $1 ($SYMBOL). It's a $TYPE, with a mass of $MASS amu. $1 has a melting point of $MELT celsius and a boiling point of $BOIL celsius."
      done
    fi
  fi
else
  # the argument not given
  echo "Please provide an element as an argument."
fi
