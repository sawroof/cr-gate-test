#!/bin/sh
# Prints a greeting. --shout upper-cases it; --polite or --hi (after --shout) says "good day" or "hi".
shout=
if [ "$1" = "--shout" ]; then
  shout=1
  shift
fi
greeting=hello
if [ "$1" = "--polite" ]; then
  greeting="good day"
  shift
elif [ "$1" = "--hi" ]; then
  greeting=hi
  shift
fi
end=
if [ "$1" = "--loud" ]; then
  end="!"
  shift
fi
if [ "$1" = "--ask" ]; then
  end="?"
  shift
fi
if [ "$1" = "--wave" ]; then
  end="$end o/"
  shift
fi
whisper=
if [ "$1" = "--whisper" ]; then
  whisper=1
  shift
fi
if [ "$1" = "--name" ]; then
  shift
fi
msg="$greeting, ${1:-world}$end"
if [ -n "$whisper" ]; then
  msg=$(printf '%s' "$msg" | tr '[:upper:]' '[:lower:]')...
fi
if [ -n "$shout" ]; then
  msg=$(printf '%s' "$msg" | tr '[:lower:]' '[:upper:]')
fi
echo "$msg"
