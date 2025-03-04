#!/bin/bash

for filename in ./*.md; do
  newname=$(echo "$filename" | sed -e 's/_/-/g')
  if [ "$filename" != "$newname" ]; then
    mv "$filename" "$newname"
  fi
done
