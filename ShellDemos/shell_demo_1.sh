#!/bin/bash

echo "hello from bash"

# Single line comment

<<comment
this is
multiline comment
comment

## Working with variables
name="Oliver"
age=30
echo "My name is ${name} and I am $age years old"

## Var to store output of a command
HOSTNAME=$(hostname)
echo "Name of the machine is $HOSTNAME"

DIRECTORY_TREE=$(ls -lrt /)
echo "Directory tree is:"
echo "$DIRECTORY_TREE"
