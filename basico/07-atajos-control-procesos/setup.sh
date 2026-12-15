#!/bin/bash
set -euo pipefail

echo "=== Video 07 — student env ==="

LAB=/tmp/lab07
rm -rf "$LAB"
mkdir -p "$LAB"/demo/proyectos/{web,api} "$LAB"/demo/docs
touch "$LAB/demo/proyectos/web/"{index.html,style.css}
touch "$LAB/demo/proyectos/api/"{server.py,config.json}
echo "nota de prueba" > "$LAB/demo/docs/nota1.txt"

cat > "$LAB/tick.sh" << 'TICK'
#!/bin/bash
for i in $(seq 1 15); do echo "tick $i/15"; sleep 2; done
echo TICKS_DONE
TICK
chmod +x "$LAB/tick.sh"

HISTFILE="$HOME/.bash_history"
HISTORY_COMMANDS=(
    "ls -la $LAB/demo"
    "cat /etc/passwd"
    "sudo apt update"
    "sudo apt list --installed"
    "find /etc -name '*.conf' 2>/dev/null | head -10"
    "systemctl status ssh"
    "df -h"
    "free -h"
    "ping -c 4 127.0.0.1"
    "grep -r 'tick' $LAB 2>/dev/null"
    "ps aux | grep bash"
    "tree $LAB/demo"
    "cat /proc/cpuinfo | grep 'model name'"
    "ls -la $LAB/demo/proyectos/web"
    "ls -la $LAB/demo/proyectos/api"
)

touch "$HISTFILE" 2>/dev/null || true
for cmd in "${HISTORY_COMMANDS[@]}"; do
    echo "$cmd" >> "$HISTFILE" 2>/dev/null || true
done

if [ ! -f "$HOME/.bashrc" ]; then
    if [ -f /etc/skel/.bashrc ]; then
        cp /etc/skel/.bashrc "$HOME/.bashrc"
    else
        printf '# ~/.bashrc\nif [ -f /etc/bashrc ]; then\n    . /etc/bashrc\nfi\n' > "$HOME/.bashrc"
    fi
fi

echo "✔ practice env at $LAB (tick.sh + demo tree + 15 history lines appended)"
ls -R "$LAB" | head -20
exit 0
