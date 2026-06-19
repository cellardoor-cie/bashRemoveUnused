#!/opt/homebrew/bin/bash


touch tmp324.txt
for ((i=0; i<5; i++)); do
    printf "%-6s%-6s%-6s%-6s%-6s%-6s%-6s%-6s\n" "=" "=" "=" "=" "=" "=" "=" "=" >> tmp324.txt
done


if [[ $1 == inspect ]]; then 
    if [[ -z "$2" ]]; then
        printf "invalid. Empty directory argument\n"
        exit
    fi
    if [[ ! -e "$2" ]]; then
        printf "invalid. Path: %s does not exist\n" "$2"
        exit
    fi
   
    if [[ -z "$3" && -z "$4" ]]; then 
        printf "%s\n" "Inspect: $2" > dirInspect.txt
        cat tmp324.txt >> dirInspect.txt

        du -ah "$2" | sort -hr -k 1 >> dirInspect.txt

        #sed -E -i "" -e '7,${/\....$/!d;}' dirInspect.txt
        #awk '
        #  NR < 7 { print; next }

        #  (/\....$/) { print }
        #' dirInspect.txt > tmp325.txt
    
        awk 'NR==1,NR==6 {print}' dirInspect.txt > tmp325.txt
        awk '(/\....$/) {print}' dirInspect.txt >> tmp325.txt
        cat tmp325.txt > dirInspect.txt
        rm tmp325.txt
        vim dirInspect.txt
    else
        if [[ "$3" == --depth && "$4" =~ ^[0-9]+$ ]]; then
            printf "Inspect: " > dirInspect.txt
            du -sh "$2" >> dirInspect.txt
            cat tmp324.txt >> dirInspect.txt

            du -d "$4" -h "$2" | sort -hr -k 1 > tmp325.txt
            #egrep -m 1 -F "$2" tmp325.txt > tmp325.txt 
            tail -n +2 tmp325.txt >> dirInspect.txt
            tail -n +2 tmp325.txt
            rm tmp325.txt
        fi
    fi


    rm tmp324.txt
    exit
fi

cat tmp324.txt > documentBloat.txt
printf "%s\n" "============   Desktop   =============" >> documentBloat.txt
du -ah ~/Desktop/* 2>/dev/null | sort -hr -k 1 | head -n 50 >> documentBloat.txt 

#cat tmp324.txt >> documentBloat.txt
#printf "%s\n" "============Application Support============" >> documentBloat.txt
#du -sh ~/Library/Application\ Support/* 2>/dev/null | sort -hr >> documentBloat.txt 

cat tmp324.txt >> documentBloat.txt
printf "%s\n" "============     Storage      =============" >> documentBloat.txt
df -H >> documentBloat.txt 
rm tmp324.txt
vim documentBloat.txt
