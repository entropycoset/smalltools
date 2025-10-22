export DISPLAY=:25

arg=${1:-wide}

case "$arg" in
	wide)
		size="3400x1400x16"
	;;
	big)
		size="3840x2160x16"
	;;
	med)
		size="3200x2048x16"
	;;
	*)
		size="3200x2048x16"
	;;
esac


Xvfb $DISPLAY -screen 0 "$size" &

# fluxbox &

startxfce4 & # ok

# x11vnc  -display $DISPLAY -bg -forever -nopw -quiet -listen localhost -xkb # ok
# x11vnc  -display $DISPLAY -bg -forever -nopw -quiet -listen localhost -xkb -auth /home/$USER/.Xauthority

x11vnc -repeat  -display $DISPLAY -bg -forever -nopw -quiet -listen localhost -xkb -auth /home/$USER/.Xauthority

# x11vnc -repeat -display $DISPLAY -bg -forever -nopw -quiet -listen localhost -xkb
xset r rate 140 40

nohup xterm &

