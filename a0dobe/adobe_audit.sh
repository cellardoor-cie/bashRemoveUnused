#!/opt/homebrew/bin/bash

(
echo "============ PROCESSES ============"
printf "COMMAND: %s\n" 'ps aux | grep -i '\''[a]dobe'\'''
ps aux | grep -i '[a]dobe'

echo
echo
printf "\n============ OPEN FILES ============\n"
printf "COMMAND: %s\n" "lsof | grep -i \"adobe\""
lsof | grep -i "adobe"

echo
echo
printf "\n============ LAUNCH AGENTS ============\n"
printf "COMMAND: %s\n" "ls ~/Library/LaunchAgents | grep -i \"adobe\""
ls ~/Library/LaunchAgents | grep -i "adobe"

echo
echo
printf "\n============ FILES ============\n"
printf "COMMAND: %s\n" "mdfind adobe"
mdfind adobe\
) > tmp_file1.txt

#sed -E -i "" 's///g' tmp_file1
egrep "={12}.+={12}" tmp_file1.txt > adobe_audit.txt
sed -E -i "" "s/={12}.+={12}/XXX/g" adobe_audit.txt
printf "\n\n" >> adobe_audit.txt
cat tmp_file1.txt >> adobe_audit.txt

egrep -n "={12}.+={12}" adobe_audit.txt > tmp_file2.txt
printf "\n\n" >> tmp_file2.txt
cat tmp_file1.txt >> tmp_file2.txt
cat tmp_file2.txt > adobe_audit.txt

rm -f tmp_file1.txt tmp_file2.txt

if [[ $1 == open ]]; then 
    vim adobe_audit.txt 
fi
