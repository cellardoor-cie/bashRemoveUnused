#!/opt/homebrew/bin/bash

#(1) set up a directory titled A0PPLICATION. 
#(2) cp files from d0oogle into A0PPLICATION
#(3) replace all files *Google* copied from d0oogle with *APPLICATION*
#
#(1) read APPLICATION argument like an array and insert a 0(zero character) into element[1]
#    save this edited argument into a variable so that - mkdir $var
#(2) cp ./G0oogle/*Google* ./$var
#(3) find . -type f -name '*Google*' | while read -r file; do
#        echo mv -- "$file" "${file//Google/affinity}"
#    done

#read in APPLICATION name
if [[ -z "$1" ]]; then
    printf "%s\n%s\n" "Empty argument string. Insert existing application name." "Argument is case-insensitive"
    printf "%s\n" "Reference appBloat.txt for available applications"
    exit
fi

dir="${1:0:1}0${1:1}"
#sed -E -e "s/\(.\)/\10/g" <<< "$dir" 

#printf "%s\n" "$dir"
mkdir "$dir"

cp -vRp ./G0oogle/ "./$dir"

find "./$dir/" -type f \( -name "*Google*" -o -name "setUpOGAudit.sh" \) -print0 | 
while IFS= read -r -d '' file; do
    new_file="${file//Google/$1}"
    app_regex="[${1:0:1}]${1:1}"

    mv -- "$file" "$new_file"
    sed -E -i "" "s/[gG]oogle/$1/g" "$new_file"
    sed -E -i "" "s/\[[gG]\]oogle/$app_regex/g" "$new_file"
    #sed -E -i "" "s/\[G\]oogle/$1/g" "$new_file"
done

printf "\n%s\n" "$dir"
printf "================================\n"
ls -aFl "./$dir" | sort -nr -k 5 | awk '{print $9}'
#ls -F "./$dir" | sed "s/ /\\n/g"

