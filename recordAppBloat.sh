#!/opt/homebrew/bin/bash

touch tmp324.txt
for ((i=0; i<5; i++)); do
    printf "%-6s%-6s%-6s%-6s%-6s%-6s%-6s%-6s\n" "=" "=" "=" "=" "=" "=" "=" "=" >> tmp324.txt
done

cat tmp324.txt > appBloat.txt
printf "%s\n" "============   Applications   =============" >> appBloat.txt
du -sh /Applications/* 2>/dev/null | sort -hr >> appBloat.txt 

cat tmp324.txt >> appBloat.txt
printf "%s\n" "============Application Support============" >> appBloat.txt
du -sh ~/Library/Application\ Support/* 2>/dev/null | sort -hr >> appBloat.txt 

cat tmp324.txt >> appBloat.txt
printf "%s\n" "============     Storage      =============" >> appBloat.txt
df -H >> appBloat.txt 
rm tmp324.txt
vim appBloat.txt
