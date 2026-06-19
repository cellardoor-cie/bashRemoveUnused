#!/opt/homebrew/bin/bash

find ~ /Library /Applications \
\( -path "$HOME/Desktop/CODE" -o \
-path "$HOME/Desktop/Moral Machine" -o \
-path "$HOME/Desktop/Photography" -o \
-path "/Library/Developer/CommandLineTools" \) -prune \
-o -iname '*adobe*' -print \
> PREadobe_auditOG.sh 2>error.log

#sed -i "" 's/ /\\ /g; s/\(/\\\(/g; s/\)/\\\)/g;' PREadobe_auditOG.sh
sed -i "" 's/^/du -sh "/g; s/$/"/' PREadobe_auditOG.sh
#sed 's/^du -sh /stat -f "%Su %Sg %p %SR" /g' PREadobe_auditOG.sh >adobeOwnership.sh

truncate -s 0 error.log
./PREadobe_auditOG.sh 2>error.log | sort -hr -k 1 > adobe_auditOG.txt 
if [[ -s error.log ]]; then 
    printf "%s\n" "error.log printed to" 
    printf "\n%s\n\n" "================================================================================================" >> error.log
fi

sed -E "s|^[ ]*[0-9]+(\.[0-9]+)?[BKMGTP]\t|stat -f \"%Su %Sg %Sp %R\" \"|g; s|$|\"|g;" adobe_auditOG.txt > adobeOwnership.sh
./adobeOwnership.sh > adobeOwnership.txt 2>>error.log
if [[ -s error.log  ]]; then 
    printf "\n%s\n\n" "================================================================================================" >> error.log
fi
