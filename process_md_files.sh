#!/bin/bash

# Script to do mass fixes for Markdown files created from Confluence export

for filename in ./*.md; do
  if [ -f "$filename" ]; then
    echo "Processing file: $filename"
    # remove all lines that begin with ::
    # sed -i.bak '/^::/d' "$filename"
    # remove the Created by line at the start
    #sed -i.bak '/^Created by/d' "$filename" 
    # remove opening [ character at the start of images
    #sed -i.bak 's/^\[\(!.*\)/\1/' "$filename"
    # remove the {.cofluence-embedded-image ... } block from after image link across multiple lines
    #perl -0777 -i.bak -pe 's/{\.confluence-embedded-image[^}]*}//gs' "$filename"
    # Remove all blocks that begin with {. and end with }
    perl -0777 -i.bak -pe 's/{\..*?}//gs' "$filename"
    # Remove other non-useful content blocks such as {style=...}, {height=...}, and {linked-resource-id=...}
    perl -0777 -i.bak -pe 's/{(style|height|linked-resource-id).*?}//gs' "$filename"
    # strip the final ] character after image (when preceded by ) character ) at end of lina
    #sed -i.bak 's/)\]$/)/' "$filename"
    # Strip atlassian URL
    #sed -i.bak 's|(https://www\.atlassian\.com/)||g' "$filename"
    # covert {# ... } to anchor tags that Github actually understands
    #sed -i.bak 's/{#\([^}]*\)}/<a id='\''\1'\''><\/a>/g' "$filename"
    
    ## TODO lots of links to other wiki pages are broken, making it hard to navigate from top level pages ex: For System Administrators, to children pages
    ## Need to clean up things that look like (Known-Issues_770048326.html) to look like (Known-Issues)
    ## This looks for any pattern _*.html and removes everything starting at the underscore. Md page names contain only dashes, not underscores
    sed -i.bak 's/\(.*\)_.*\.html/\1/' "$filename"
    
    ## This looks for the navigation pattern that begins with and removes the first options and re-numbers the remaining
    perl -i.bak -ne 'if (/^\s*1\.\s+\[IUB Libraries - AMP \(Audiovisual Metadata Platform\)\]\(index\.html\)/) { $in_list = 1; $i = 1; next } if ($in_list && /^\s*\d+\.\s+\[.*?\]\(.*?\)/) { s/^\s*\d+\./($i++) . "."/e } else { $in_list = 0 } print' "filename"

    # To make header navigation work, need to fix all the nav links
    #sed -i.bak 's/Documentation_683706281\.html/Documentation/g' "$filename"
    #sed -i.bak 's/For-Developers_683706325\.html/For-Developers/g' "$filename"
    #sed -i.bak 's/683706341\.html/Home/g' "$filename"
    #sed -i.bak 's/AMP-User-Guide_683706353\.html/AMP-User-Guide/g' "$filename"
    #sed -i.bak 's/Archived-Pages_683706323\.html/Archived-Pages/g' "$filename"
    #sed -i.bak 's/Phase-2-MGM-Evaluations_714048404\.html/Phase-2-MGM-Evaluations/g' "$filename"
    #sed -i.bak 's/For-Collection-Managers_683706321\.html/For-Collection-Managers/g' "$filename"
    #sed -i.bak 's/683706318\.html/AMP-User-Guide-and-Glossary/g' "$filename"
    #sed -i.bak 's/683706400\.html/MGMs-Metadata-Generation-Mechanisms/g' "$filename"
    #sed -i.bak 's/Content-Structure_683706300\.html/Content-Structure/g' "$filename"
    #sed -i.bak 's/683706313\.html/Presentations-and-Demos/g' "$filename"
    #sed -i.bak 's/For-System-Administrators_683706319\.html/For-System-Administrators/g' "$filename"
    #sed -i.bak 's/AMPPD-REST-API_683706337\.html/AMPPD-REST-API/g' "$filename"
    #sed -i.bak 's/MGM-Adapters_683706231\.html/MGM-Adapters/g' "$filename"
    
  else
    echo "No .md files found in the current directory."
  fi
done
