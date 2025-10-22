set -x
./vnc-kill.sh
sleep 1
nohup bash ./vnc.sh "$@" &


