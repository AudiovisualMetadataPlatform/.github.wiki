#!/bin/bash

# Script to remove lines starting with "::" from all .md files in the current directory

for filename in ./*.md; do
  if [ -f "$filename" ]; then
    echo "Processing file: $filename"
    # remove all lines that begin with ::
    # sed -i.bak '/^::/d' "$filename"
    # remove the Created by line at the start
    #sed -i.bak '/^Created by/d' "$filename" 
    # remove opening [ character at the start of images
    sed -i.bak 's/^\[\(!.*\)/\1/' "$filename"
    # remove the {.cofluence-embedded-image ... } block from after image link across multiple lines
    perl -0777 -i.bak -pe 's/{\.confluence-embedded-image[^}]*}//gs "$filename"
    # strip the final ] character after image (when preceded by ) character ) at end of lina
    sed -i.bak 's/)\]$/)/' "$filename"
    # Strip atlassian URL
    sed -i.bak 's|(https://www\.atlassian\.com/)||g' "$filename"
    # covert {# ... } to anchor tags that Github actually understands
    sed -i.bak 's/{#\([^}]*\)}/<a id='\''\1'\''><\/a>/g' "$filename"
  else
    echo "No .md files found in the current directory."
  fi
done
