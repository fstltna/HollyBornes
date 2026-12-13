#!/bin/sh
# Compile HollyBornes into a standalone Linux x64 executable for the snap.
# Needs the Hollywood installation (with RapaGUI's linker plugin) on this machine.
set -e
cd "$(dirname "$0")"
HW="../Hollywood"
mkdir -p prebuilt
"$HW" HollyBornes.hws -compile prebuilt/HollyBornes -exetype linux64 -linkplugins
chmod +x prebuilt/HollyBornes
echo "Built prebuilt/HollyBornes. Now run: snapcraft"
