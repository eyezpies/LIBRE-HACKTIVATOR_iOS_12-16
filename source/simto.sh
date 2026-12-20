# i3T4AN (Ethan Blair) — project maintainer
# Project: LIBRE-HACKTIVATOR_iOS_12-16
# File: source/simto.sh
# First tracked: 2026-03-13

echo "IOS, SIM CARD DUMP TO"
echo "Checking for python3..."
if ! [ -x "$(command -v python3)" ]; then
  echo 'Error: python3 is not installed.' >&2
  exit 1
else
  echo "python3 is installed"
fi
echo "Checking for pip3..."
if ! [ -x "$(command -v pip3)" ]; then
  echo 'Error: pip3 is not installed.' >&2
  exit 1
else
  echo "pip3 is installed"
fi
echo "Installing required libs..."
sudo pip3 install paramiko
echo "Launching shell"
python3 ./source/scripts/sim.py restore
