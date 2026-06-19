#!/opt/homebrew/bin/bash


if [[ $# -eq 0 ]]; then
    printf "%s\n" "Improper or empty arguments: must be (1) \"none\" or (2) \"[0-9]+\" or (3) \"[0-9]+,[0-9]+\","
    printf "%s\n" "where first range in (3) must be smaller than second range"
    exit
fi
   

separator="===============================================================================================" 
truncate -s 0 error.log
#check if argument one equals "none"
if [[ "$1" == "none" ]]; then
    printf "%s\n" "print zero changes"
elif [[ "$1" == "all" ]]; then 
    printf "%s\n" "removing all files"
    if [[ ! -e files2Remove.sh ]]; then
        touch files2Remove.sh
        chmod 744 files2Remove.sh
    fi
    #cat adobe_auditDelta.txt > files2Remove.sh
    #sed -E -i "" "s|^[ ]*[0-9]+(\.[0-9])+?[BKMGTP]\t|sudo rm -rf \"|g; s|$|\"|g" files2Remove.sh
    #cat -vet files2Remove.sh
    while IFS= read -r line; do
        file_path="/${line#*/}"
        owner=$(stat -f %u "$file_path" 2>error.log)
        #if owner equals user ID, omit sudo
        if [[ $owner == $(id -u) ]]; then
            printf "%s\n" "rm -rfv \"$file_path\"" >> files2Remove.sh
        elif [[ $owner == $(id -u root) ]]; then
            printf "%s\n" "sudo rm -rfv \"$file_path\"" >> files2Remove.sh 
        fi
    done < adobe_auditDelta.txt
    ./files2Remove.sh >>filesRemoved.txt 2>error.log
    printf "\n%s\n\n" "$separator" >> filesRemoved.txt 
    truncate -s 0 files2Remove.sh
elif [[ "$1" == "files2Remove.sh" || "$1" == "./files2Remove.sh" ]]; then
    if [[ ! -e files2Remove.sh ]]; then 
        printf "%s\n" "$1 does not exist. Conduct search on adobeRemove.sh to create and add to files2Remove.sh"
        exit
    fi
    ./files2Remove.sh >>filesRemoved.txt 2>error.log 
    printf "\n%s\n\n" "$separator" >> filesRemoved.txt 
    truncate -s 0 ./files2Remove.sh
elif [[ "$1" == "search" ]]; then
    #if a line contains the regex: how do I read a file line by line?
    #then save the filepath into a variable using awk. The variable is in column two.
    #then execute "sudo rm -v $var"
    #printf "%s\n" "$2"
    if [[ ! -e files2Remove.sh ]]; then
        touch files2Remove.sh
        chmod 744 files2Remove.sh
    fi 
    while IFS= read -r line; do
        if [[ $line =~ $2 ]]; then
            #printf "%s\n" "$line"
            #file_path=$(printf '%s\n' "$line" | awk '{match($0, /\//); print substr($0, RSTART)}')
            file_path="/${line#*/}"
            owner=$(stat -f %u "$file_path" 2>error.log)
            #if owner equals user ID, omit sudo
            if [[ $owner == $(id -u) ]]; then
                printf "%s\n" "rm -rfv \"$file_path\"" >> files2Remove.sh
            elif [[ $owner == $(id -u root) ]]; then
                printf "%s\n" "sudo rm -rfv \"$file_path\"" >> files2Remove.sh 
            fi
        fi
    done < adobe_auditDelta.txt
    vim ./files2Remove.sh
    exit
elif [[ "$1" =~ ^[0-9]+(,[0-9]+)?(f)?$ ]]; then 
    if [[ ! -e files2Remove.sh ]]; then
        touch files2Remove.sh
        chmod 744 files2Remove.sh
    fi
    for (( i=1;i<=$#;i++ )); do
        if [[ "${!i}" =~ ^([0-9]+(,[0-9]+)?)(f?)$ ]]; then
            # print out adobe_auditDelta line(s) to files2Remove.sh
            line_num="${BASH_REMATCH[1]}"
            force="${BASH_REMATCH[3]}"
            if [[ -z "$force" ]]; then 
                sed -nE "$line_num{ s|^[ ]*[0-9]+(\.[0-9]+)?[BKMGTP]\t|rm -rfv \"|g; s|$|\"|; p; }" adobe_auditOG.txt >> files2Remove.sh         
            else
                sed -nE "$line_num{ s|^[ ]*[0-9]+(\.[0-9]+)?[BKMGTP]\t|sudo rm -rfv \"|; s|$|\"|g; p; }" adobe_auditOG.txt >> files2Remove.sh         
            fi
        fi
    done 
    #cat -vet files2Remove.sh
    printf "%s\n" "am I here?"
    vim files2Remove.sh
    ./files2Remove.sh 2>>error.log >> filesRemoved.txt
    printf "\n%s\n\n" "$separator" >> filesRemoved.txt 
    printf "%s\n" "or here?"
    truncate -s 0 files2Remove.sh
fi

if [[ -s error.log ]]; then 
    printf "%s\n" "error.log printed to"
    printf "\n%s\n\n" "$separator" >> error.log
fi

find ~ /Library /Applications \
\( -path "$HOME/Desktop/CODE" -o \
-path "$HOME/Desktop/Moral Machine" -o \
-path "$HOME/Desktop/Photography" -o \
-path "/Library/Developer/CommandLineTools" \) -prune \
-o -iname '*adobe*' -print \
> PREadobe_auditDelta.sh 2>>error.log

if [[ -s error.log ]]; then 
    printf "%s\n" "error.log printed to"
    printf "\n%s\n\n" "$separator" >> error.log
fi

#sed -i "" 's/ /\\ /g' PREadobe_auditDelta.sh
sed -i "" 's/^/du -sh "/g; s/$/"/' PREadobe_auditDelta.sh
./PREadobe_auditDelta.sh 2>>error.log | sort -hr -k 1 > adobe_auditDelta.txt

#find differences between the files and output the line count of the audit delta file
diff -y adobe_auditOG.txt adobe_auditDelta.txt > adobe_auditDiff.txt
vim adobe_auditDiff.txt
wc -l adobe_auditDelta.txt
if [[ -s error.log ]]; then
    printf "%s\n" "error.log printed to"
fi
