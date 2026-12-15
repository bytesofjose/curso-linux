# Soluciones — Video 07

Construye el lab primero (`setup.sh`), luego `LAB=/tmp/lab07`, shell interactiva.

## 1. Línea larga sin mouse

```bash
LAB=/tmp/lab07
# escribe SIN Enter:
ls -la $LAB/demo/proyectos/web
# Ctrl+A al inicio, Ctrl+E al final, Alt+B una palabra atrás
# Ctrl+W borra "web", Ctrl+Y lo pega de vuelta, bórralo otra vez con Ctrl+W
# escribe api, Enter:
ls -la $LAB/demo/proyectos/api
```

Pasa: la salida lista `server.py` y `config.json`. El `Ctrl+Y` intermedio demuestra el yank.

## 2. Historial y alias

```bash
LAB=/tmp/lab07
ls $LAB/demo
!!
mkdir $LAB/mia
cd !$
pwd            # /tmp/lab07/mia
cd $LAB
history | tail -5
!n             # n = número del ls visto arriba
# Ctrl+R, escribe apt, Enter en una coincidencia
alias ll='ls -la'
alias ..='cd ..'
alias
unalias ..
echo "alias ll='ls -la'" >> ~/.bashrc
source ~/.bashrc
alias ll
```

Pasa: `!!` repite el `ls`, `cd !$` cae en `mia`, `!n` re-ejecuta el `ls`, `Ctrl+R apt` trae un comando con apt, `alias` lista `ll` y `..`, tras `unalias` solo queda `ll`, y en terminal nueva `ll` sigue funcionando (línea en `~/.bashrc`).

## 3. Jobs de principio a fin

```bash
LAB=/tmp/lab07
ping -c 30 127.0.0.1
# Ctrl+C
echo $?   # 0: ping atrapa SIGINT e informa interrupción exitosa

bash $LAB/tick.sh
# Ctrl+C a los 2-3 ticks
echo $?   # 130 = 128 + 2 (SIGINT)

bash $LAB/tick.sh
# Ctrl+Z -> "[1]+ Stopped"
jobs -l
bg
# escribe algo: no pasa nada, las teclas no llegan al fondo
jobs -l   # Running
fg
# Ctrl+Z -> Stopped otra vez
bg
kill %1
jobs -l   # vacío
ps aux | grep tick.sh | grep -v grep   # vacío

ping -c 5 127.0.0.1 &
jobs -l
fg        # espera el resumen; si ya terminó: "no current job"
```

Pasa: códigos `0` y `130`, `jobs -l` vacío tras `kill %1`, `ps` sin restos de `tick.sh`, y el `ping &` listado y recogido con `fg`.

---

Build the lab first (`setup.sh`), then `LAB=/tmp/lab07`, interactive shell.

## 1. Long line, no mouse

```bash
LAB=/tmp/lab07
# type WITHOUT Enter:
ls -la $LAB/demo/proyectos/web
# Ctrl+A to start, Ctrl+E to end, Alt+B one word back
# Ctrl+W deletes "web", Ctrl+Y pastes it back, delete once more with Ctrl+W
# type api, Enter:
ls -la $LAB/demo/proyectos/api
```

Pass: output lists `server.py` and `config.json`. The middle `Ctrl+Y` proves the yank.

## 2. History and aliases

```bash
LAB=/tmp/lab07
ls $LAB/demo
!!
mkdir $LAB/mia
cd !$
pwd            # /tmp/lab07/mia
cd $LAB
history | tail -5
!n             # n = number of the ls seen above
# Ctrl+R, type apt, Enter on one match
alias ll='ls -la'
alias ..='cd ..'
alias
unalias ..
echo "alias ll='ls -la'" >> ~/.bashrc
source ~/.bashrc
alias ll
```

Pass: `!!` repeats the `ls`, `cd !$` lands in `mia`, `!n` re-runs the `ls`, `Ctrl+R apt` brings an apt command, `alias` lists `ll` and `..`, after `unalias` only `ll` remains, and in a fresh terminal `ll` still works (line present in `~/.bashrc`).

## 3. Jobs end to end

```bash
LAB=/tmp/lab07
ping -c 30 127.0.0.1
# Ctrl+C
echo $?   # 0: ping traps SIGINT and reports a clean interrupt

bash $LAB/tick.sh
# Ctrl+C after 2-3 ticks
echo $?   # 130 = 128 + 2 (SIGINT)

bash $LAB/tick.sh
# Ctrl+Z -> "[1]+ Stopped"
jobs -l
bg
# type something: nothing happens, keys no longer reach the background
jobs -l   # Running
fg
# Ctrl+Z -> Stopped again
bg
kill %1
jobs -l   # empty
ps aux | grep tick.sh | grep -v grep   # empty

ping -c 5 127.0.0.1 &
jobs -l
fg        # waits for the summary; if already done: "no current job"
```

Pass: exit codes `0` and `130`, empty `jobs -l` after `kill %1`, no `tick.sh` leftovers in `ps`, and the background `ping &` listed then collected with `fg`.
