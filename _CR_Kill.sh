#!/bin/bash

# _CR_Kill.sh Written by DaveTheBuskerUK@gmail.com
# With much help / inspiration from the linux community, Linux Format Magazine, The ABS Guide..
# use tr command to remove \r [CR] characters from Windows / DOS generated bash scripts
# 20260403 First draft.

# Exit if script is already running.
if [[ "`pidof -x $(basename $0) -o %PPID`" ]]; then notify-send -u critical "$(basename $0) is already running - exiting"; exit 1; fi

# SETUP
umask 000 # all files created by script are world rwx

### Expected input
### _CR_Kill.sh -b filename
### -b = batch mode, take all input from CLI
### future updates - add other switches for interactive mode, find affected files etc.

# VARIABLES
ScriptName="$0" ## script name with path
ScriptFname="${0##*/}"  ## remove path from string, keep only filename and extension
OriginDir=`pwd`
tempfile="trtemp__--__20260403_1404.sh" ## hopefully unique filename to avoid clobbering a real file
crchars="^M"
reqdargs="2" ## 2 arguments are expected
argcnt="$#" ## number of arguments passed to script
rmode="$1" # should be -b for now - run mode
fname="$2" # file to work on

# INITIAL TESTS

## Test for correct number of inputs
if [ "$argcnt" != "$reqdargs" ]
  then
    echo "Script requires 2 argments, -mode and filename"
    echo "Exiting"
    echo""
    exit 1
fi

## Don't run on this script, it will trigger false positives and edit itself
if [ "$fname" == "$ScriptName" ] || [ "$fname" == "$ScriptFname" ]
   then
    echo "This script should not be run on itself"
    echo "Exiting"
    echo ""
    exit 1
fi

## check for -b batch mode, other options could be added later
if [ "$rmode" == "-b" ]
  then
    echo ""
  else
    echo "script only works with -b batch mode for now"
    echo "rerun with :-"
    echo "$0 -b filename"
    echo "where filename is the file you want to cleanse of [CR] codes"
    echo "Exiting"
    echo ""
    exit 1
fi

## check if file exists
if ! [ -f "$fname" ]
  then
    echo "File $fname not found"
    echo "Exiting"
    exit 1
fi

## MAIN

## check file for [CR] codes, \r is stored as ^M
cat -v "$fname" | grep \\"$crchars" > /dev/null
charfound="$?"

if [ "$charfound" == "0" ]
  then
    mv "$fname" "$tempfile"
    tr -d "\r" < "$tempfile" > "$fname" && rm "$tempfile"
    echo ""
    echo "[CR] codes have been removed from $fname"
    echo ""
  else
    echo "$fname does not contain [CR] code $crchars"
    echo "Exiting"
    exit 1
fi

## END
exit 0 ## Exit with code 0
