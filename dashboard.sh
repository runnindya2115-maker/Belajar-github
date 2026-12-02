#!/data/data/com.termux/files/usr/bin/bash

#COLOR
GREEN='\033[0;32m'
BLUE='\033[0;34m'
CYAN='\033[0;36m'
RESET='\033[0m'

welcome=$(cat << EOF

|       / ///// /      ///// ///// /|  /| ||||| 
|  /|  / /__   /      /     /   / / | / | |__
| / | / /     /      /     /   / /  |/  | |
|/  |/ ///// /____  ///// ///// /       | |||||
EOF
)
#PANEL WELCOME
clear

echo -e "${GREEN}"
echo "________________________________________________" 
echo "       FOREVAN        "
echo "================================================"
echo
echo "________________________________________________"
echo "                $welcome                     "
echo "================================================"
echo -e "${RESET}" 


#Info sistem
info_system() {

echo -e "${GREEN}"
printf "%-15s : %s\n" "Hostname"      "$(hostname)"
printf "%-15s : %s\n" "Kernel"        "$(uname -r)"
printf "%-15s : %s\n" "Architecture"  "$(uname -m)"
printf "%-15s : %s\n" "Android"       "$(getprop ro.build.version.release)"
printf "%-15s : %s\n" "Device model"  "$(getprop ro.product.model)"
printf "%-15s : %s\n" "Bash"          "$BASH_VERSION"
printf "%-15s : %s\n" "system uptime" "$(uptime)"
printf "%-15s : %s\n" "Date"          "$(date)"
echo -e "${RESET}"

}

#info storage
info_storage() {

total_storage=$(df -h /storage/emulated/0 | awk 'END {print $2}')
used_storage=$(df -h /storage/emulated/0 | awk 'END {print $3}')
available_storage=$(df -h /storage/emulated/0 | awk 'END {print $4}')
usage_storage=$(df -h /storage/emulated/0 | awk 'END {print $5}')
moutedon=$(df -h /storage/emulated/0 | awk 'END {print $6}')
filesystem=$(df -h /storage/emulated/0 | awk 'END {print $1}')



echo -e "${CYAN}"
printf "%-18s : %s\n" "Total storage"     "$total_storage"
printf "%-18s : %s\n" "Used storage"      "$used_storage"
printf "%-18s : %s\n" "Available storage" "$available_storage" 
printf "%-18s : %s\n" "Usage persentage"  "$usage_storage"
printf "%-18s : %s\n" "Mouted on"         "$moutedon"
printf "%-18s : %s\n" "Filesystem"         "$filesystem"
}


diagram_st() {

local jumlah=$1
local nilai=$2
bar=""
 for ((i=0;i<jumlah/40000000;i++)); do
 
  bar+="$nilai"
 done     

 echo "$bar"
}

info_system

Bar="$(diagram_st $(df -hP /storage/emulated/0 | awk 'END {print $3}') "█")$(diagram_st $(df -hP /storage/emulated/0 | awk 'END {print $4}') "░")"

echo "$Bar"
 jumlah1=$(($(df -hP /storage/emulated/0 | awk 'END {print $3}')/40000000))
 jumlah2=$(($(df -hP /storage/emulated/0 | awk 'END {print $4}')/40000000))
echo "$jumlah1     $jumlah2"
info_storage

