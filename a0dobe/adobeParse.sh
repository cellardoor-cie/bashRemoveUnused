#nl -ba -n ln "$1" | egrep -i "[gG]oogle[ ]*[dD]rive" | head -n "$2"

#printf "%s\n" "${!#}"
if [[ "${!#}" == check ]]; then
    #printf "%s\n" "${!#}"
    for (( i=1;i<$#;i++ )); do
        printf "%-35s" "${!i}" 
        nl -ba -n ln "${!i}" | egrep -i "adobe" | wc -l
    done
    exit
fi

if [[ "$1" == compare ]]; then
    # if equal lines across two files given a range, output the owner and file name to stdout
    # print files to stdout with "!=" between them
    for (( i=2;i<=$#;i++ )); do
        if [[ "${!i}" =~ ^([0-9]+)(,([0-9]+))? ]]; then
            begin_limit="${BASH_REMATCH[1]}"
            end_limit="${BASH_REMATCH[3]}"
            if [[ -z "$end_limit" ]]; then
                printf "$begin_limit==========================================\n"
                auditFilePath=$(awk -v ln="$begin_limit" 'NR==ln {match($0, /\//); print substr($0, RSTART)}' adobe_auditOG.txt)
                ownerFilePath=$(awk -v ln="$begin_limit" 'NR==ln {match($0, /\//); print substr($0, RSTART)}' adobeOwnership.txt)
                owner=$(awk -v ln="$begin_limit" 'NR==ln {print $1}' adobeOwnership.txt)
                printf "%20s%s\n" "" "$auditFilePath"
                printf "%-20s%s\n" "$owner" "$ownerFilePath"
            else
                #printf "%s\n" "$begin_limit,$end_limit"
                for (( i=$begin_limit; i<=$end_limit; i++ )); do
                    printf "$i==========================================\n"
                    auditFilePath=$(awk -v ln="$i" 'NR==ln {match($0, /\//); print substr($0, RSTART)}' adobe_auditOG.txt)
                    ownerFilePath=$(awk -v ln="$i" 'NR==ln {match($0, /\//); print substr($0, RSTART)}' adobeOwnership.txt)
                    owner=$(awk -v ln="$begin_limit" 'NR==ln {print $1}' adobeOwnership.txt)
                    printf "%20s%s\n" "" "$auditFilePath"
                    printf "%-20s%s\n" "$owner" "$ownerFilePath"
                done
            fi
        fi
    done
    exit
fi

if [[ "${!#}" == redirect ]]; then
    nl -ba -n ln "$1" | egrep -i "adobe" | less
else
    nl -ba -n ln "$1" | egrep -i "adobe" | sed -n "${!#}p" 
fi
