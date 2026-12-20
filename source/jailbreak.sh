# i3T4AN (Ethan Blair) — project maintainer
# Project: LIBRE-HACKTIVATOR_iOS_12-16
# File: source/jailbreak.sh
# First tracked: 2026-03-13

echo "Getting ready to jailbreak..."
sudo ./exe/jk
echo "If jailbreak was successfull you should continue"
read -p "Press button R to restart jailbreak or press enter to continue"
if [ "$REPLY" == "r" ]; then
  echo "Restarting jailbreak..."
  sudo ./source/exe/jk
else 
  echo "You selected to continue"
  sudo ./source/exe/jk
fi
