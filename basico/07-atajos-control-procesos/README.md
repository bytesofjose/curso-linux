# Video 07 — Atajos de teclado y control de procesos: jobs, fg, bg, señales

Material de estudiante. Meta: editar la línea sin mouse, reutilizar historial con alias, y mandar procesos al fondo y de vuelta sin matarlos por accidente.

## Uso

`setup.sh` deja el lab en `/tmp/lab07`: `tick.sh` para la demo de jobs, un árbol `demo/` para los `ls` largos, y 15 líneas de historial para `Ctrl+R` y `!!`. Luego:

```bash
LAB=/tmp/lab07
ls -R $LAB
bash $LAB/tick.sh
```

Los keystrokes (`Ctrl+A`, `Ctrl+R`, `Ctrl+Z`) necesitan shell interactiva — en un script no se pueden pulsar.

## Comandos

| Comando | Qué hace |
|---|---|
| `Ctrl+L`, `clear`, `reset` | Limpia pantalla (historial intacto); `reset` restaura terminal corrupta |
| `Ctrl+A`, `Ctrl+E` | Inicio / fin de línea (como Home/End) |
| `Ctrl+F`, `Ctrl+B` | Un carácter adelante / atrás (como flechas) |
| `Alt+F`, `Alt+B` | Una palabra adelante / atrás (en algunas terminales `Esc+F` / `Esc+B`) |
| `Ctrl+W` | Borra la palabra anterior al cursor |
| `Ctrl+U` | Borra desde el cursor hasta el inicio |
| `Ctrl+K` | Borra desde el cursor hasta el final |
| `Ctrl+Y` | Pega lo último borrado con `Ctrl+W`/`U`/`K` (yank) |
| `!!` | Repite el último comando (`sudo !!` cuando faltó sudo) |
| `!$` | Último argumento del comando anterior (`mkdir d`, luego `cd !$`) |
| `!n`, `!ls` | Comando número n del historial; último que empezó con `ls` |
| `history`, `history \| tail -5` | Historial completo; últimos 5 con número |
| `Ctrl+R` | Búsqueda reversa: escribe parte, `Ctrl+R` cicla, Enter ejecuta, `Ctrl+C` sale |
| `alias ll='ls -la'` | Crea atajo temporal (muere con la shell) |
| `alias`, `unalias nombre` | Lista alias; borra uno |
| `echo "alias x='...'" >> ~/.bashrc && source ~/.bashrc` | Alias permanente + recarga en la sesión |
| `Ctrl+C` | `SIGINT`: interrumpe el foreground (`echo $?` → 130 en scripts simples) |
| `Ctrl+Z` | `SIGTSTP`: suspende el foreground (sigue vivo, `Stopped`) |
| `Ctrl+D` | `EOF`: cierra stdin o sale de la shell (como `exit`) |
| `jobs`, `jobs -l` | Jobs de ESTA shell; `-l` agrega PID |
| `bg`, `fg` | Reanuda en fondo (prompt libre); trae al frente (recupera teclas) |
| `kill %1` | `SIGTERM` al job 1 sin traerlo al frente |
| `kill -STOP pid`, `kill -CONT pid` | Congela / reanuda cualquier proceso |
| `kill -9 pid` | `SIGKILL`: mata, inatrapable, último recurso |
| `ping -c 5 127.0.0.1 &` | Lanza directo al fondo con `&` |

Foreground = el único grupo atado a tu terminal, dueño de tus teclas. Background = corre sin prompt; `Ctrl+C`/`Ctrl+Z` lo ignoran. Códigos: `0` éxito, `1–127` error del programa, `128+N` muerto por señal (`130` = `128+2` `SIGINT`).

## Ejercicios

Construye el lab con `setup.sh` primero. Todo dentro de `/tmp/lab07`, shell interactiva.

1. **Línea larga sin mouse.** Escribe SIN Enter: `ls -la $LAB/demo/proyectos/web`. Con `Ctrl+A`/`Ctrl+E` salta a los extremos, con `Alt+B` retrocede una palabra y corrige `web` → `api` (borra con `Ctrl+W`, recupera con `Ctrl+Y` al menos una vez). Enter: debe listar `server.py` y `config.json`. Entregable: el comando final + su salida.
2. **Historial y alias.** Corre `ls $LAB/demo`, repítelo con `!!`. Crea `$LAB/mia` y entra con `cd !$`. Busca con `history | tail -5` el número de un `ls` y re-ejecútalo con `!n`. Pulsa `Ctrl+R`, escribe `apt`, ejecuta una coincidencia. Crea `alias ll='ls -la'` y `alias ..='cd ..'`, lista con `alias`, borra `..` con `unalias ..`. Haz permanente `ll` en `~/.bashrc` + `source ~/.bashrc`, abre otra terminal y muestra que `ll` sigue vivo. Entregable: las 5 salidas + la línea agregada a `~/.bashrc`.
3. **Jobs de principio a fin.** (a) `ping -c 30 127.0.0.1`, `Ctrl+C`, `echo $?` (ping atrapa la señal: `0`). Luego `bash $LAB/tick.sh`, `Ctrl+C`, `echo $?` (`130`). (b) Ciclo completo con el mismo script: `bash $LAB/tick.sh`, `Ctrl+Z`, `jobs -l`, `bg` (escribe algo: no pasa nada — las teclas ya no lo tocan), `fg`, `Ctrl+Z`, `bg`, `kill %1`, `jobs -l` vacío, `ps aux | grep tick.sh | grep -v grep` vacío. (c) `ping -c 5 127.0.0.1 &`, `jobs -l`, `fg`. Entregable: los dos códigos de salida + el `jobs -l` vacío final.

## Avisos

- `Ctrl+C`/`Ctrl+Z` solo llegan al foreground. En fondo el silencio es normal, no congelamiento.
- Un bucle pegado en el prompt corre DENTRO de la shell — `Ctrl+Z` lo mata en vez de suspenderlo. La demo de jobs va en archivo (`$LAB/tick.sh`).
- `kill` de jobs lleva `%`: `kill %1` mata el job 1; `kill 1` pelado ataca al PID 1 y falla.
- La salida del fondo se mezcla con lo que escribes (verás cosas tipo `kitick`) — espera 2–3 ticks en silencio antes de escribir.
- `kill -9` y `SIGSTOP` son inatrapables. `kill` educado primero, `-9` solo como último recurso.
- El alias permanente edita `~/.bashrc`: agrega UNA línea y recarga con `source`. Los temporales mueren al cerrar la terminal.
- `Ctrl+R` y `history` leen la shell interactiva. `setup.sh` agrega 15 líneas a `~/.bash_history`; si tu `Ctrl+R apt` sale vacío, abre shell nueva.

Soluciones en `SOLUCIONES.md`.

---

Student material. Goal: edit the command line without a mouse, replay history with aliases, and push jobs to the background and back without killing them by accident.

## Use

`setup.sh` seeds the lab at `/tmp/lab07`: `tick.sh` for the jobs demo, a `demo/` tree for the long `ls` lines, and 15 history lines for `Ctrl+R` and `!!`. Then:

```bash
LAB=/tmp/lab07
ls -R $LAB
bash $LAB/tick.sh
```

Keystrokes (`Ctrl+A`, `Ctrl+R`, `Ctrl+Z`) need an interactive shell — you cannot press them from inside a script.

## Commands

| Command | What it does |
|---|---|
| `Ctrl+L`, `clear`, `reset` | Clear screen (history intact); `reset` fixes a garbled terminal |
| `Ctrl+A`, `Ctrl+E` | Start / end of line (like Home/End) |
| `Ctrl+F`, `Ctrl+B` | One char forward / back (like arrows) |
| `Alt+F`, `Alt+B` | One word forward / back (on some terminals `Esc+F` / `Esc+B`) |
| `Ctrl+W` | Delete the word before the cursor |
| `Ctrl+U` | Delete from cursor to start of line |
| `Ctrl+K` | Delete from cursor to end of line |
| `Ctrl+Y` | Paste the last `Ctrl+W`/`U`/`K` kill (yank) |
| `!!` | Repeat the last command (`sudo !!` when sudo was missing) |
| `!$` | Last argument of the previous command (`mkdir d`, then `cd !$`) |
| `!n`, `!ls` | History command number n; last command starting with `ls` |
| `history`, `history \| tail -5` | Full history; last 5 with numbers |
| `Ctrl+R` | Reverse search: type a fragment, `Ctrl+R` cycles, Enter runs, `Ctrl+C` quits |
| `alias ll='ls -la'` | Temporary shortcut (dies with the shell) |
| `alias`, `unalias name` | List aliases; delete one |
| `echo "alias x='...'" >> ~/.bashrc && source ~/.bashrc` | Permanent alias + reload into the session |
| `Ctrl+C` | `SIGINT`: interrupt the foreground (`echo $?` → 130 in simple scripts) |
| `Ctrl+Z` | `SIGTSTP`: suspend the foreground (still alive, `Stopped`) |
| `Ctrl+D` | `EOF`: close stdin or leave the shell (like `exit`) |
| `jobs`, `jobs -l` | Jobs of THIS shell; `-l` adds PIDs |
| `bg`, `fg` | Resume in background (prompt back); bring to foreground (keys back) |
| `kill %1` | `SIGTERM` to job 1 without bringing it forward |
| `kill -STOP pid`, `kill -CONT pid` | Freeze / resume any process |
| `kill -9 pid` | `SIGKILL`: kill, untrappable, last resort |
| `ping -c 5 127.0.0.1 &` | Launch straight into background with `&` |

Foreground = the one process group tied to your terminal, owner of your keys. Background = runs with no prompt; `Ctrl+C`/`Ctrl+Z` ignore it. Exit codes: `0` success, `1–127` program error, `128+N` killed by signal (`130` = `128+2` `SIGINT`).

## Exercises

Build the lab with `setup.sh` first. All work inside `/tmp/lab07`, interactive shell.

1. **Long line, no mouse.** Type WITHOUT Enter: `ls -la $LAB/demo/proyectos/web`. Jump with `Ctrl+A`/`Ctrl+E`, step back one word with `Alt+B`, fix `web` → `api` (delete with `Ctrl+W`, yank back with `Ctrl+Y` at least once). Press Enter: it must list `server.py` and `config.json`. Deliverable: the final command + its output.
2. **History and aliases.** Run `ls $LAB/demo`, repeat it with `!!`. Create `$LAB/mia` and enter it with `cd !$`. Find an `ls` entry number with `history | tail -5` and re-run it with `!n`. Press `Ctrl+R`, type `apt`, run one match. Create `alias ll='ls -la'` and `alias ..='cd ..'`, list with `alias`, delete `..` with `unalias ..`. Make `ll` permanent in `~/.bashrc` + `source ~/.bashrc`, open a second terminal and show `ll` still works. Deliverable: the 5 outputs + the line appended to `~/.bashrc`.
3. **Jobs end to end.** (a) `ping -c 30 127.0.0.1`, `Ctrl+C`, `echo $?` (ping traps the signal: `0`). Then `bash $LAB/tick.sh`, `Ctrl+C`, `echo $?` (`130`). (b) Full cycle with the same script: `bash $LAB/tick.sh`, `Ctrl+Z`, `jobs -l`, `bg` (type something: nothing happens — keys no longer reach it), `fg`, `Ctrl+Z`, `bg`, `kill %1`, empty `jobs -l`, empty `ps aux | grep tick.sh | grep -v grep`. (c) `ping -c 5 127.0.0.1 &`, `jobs -l`, `fg`. Deliverable: both exit codes + the final empty `jobs -l`.

## Warnings

- `Ctrl+C`/`Ctrl+Z` only reach the foreground. Silence in background is normal, not a hang.
- A loop pasted at the prompt runs INSIDE the shell — `Ctrl+Z` kills it instead of suspending it. The jobs demo must run from a file (`$LAB/tick.sh`).
- Job kill needs `%`: `kill %1` kills job 1; bare `kill 1` targets PID 1 and fails.
- Background output mixes with what you type (you will see `kitick`-like blends) — wait 2–3 quiet ticks before typing.
- `kill -9` and `SIGSTOP` are untrappable. Polite `kill` first, `-9` only as a last resort.
- A permanent alias edits `~/.bashrc`: append ONE line and reload with `source`. Temporary ones die when the terminal closes.
- `Ctrl+R` and `history` read the interactive shell. `setup.sh` appends 15 lines to `~/.bash_history`; if your `Ctrl+R apt` comes up empty, open a fresh shell.

Solutions in `SOLUCIONES.md`.
