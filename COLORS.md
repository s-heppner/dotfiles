# Terminal Colors

The terminal color scheme is built on the [base16](https://github.com/chriskempson/base16)
system: a palette of 16 colors (`base00`–`base0F`) with well-defined roles.
Multiple palettes can be installed and switched at runtime.

This repo ships no palette files, so that it does not republish other people's
color schemes. It has one built-in palette, **`terminal`**, which is the
default: it uses the terminal's own 16 colors (see
[The `terminal` palette](#the-terminal-palette)). Real palettes come from
other repos, for example a private dotfiles repo, which link them into
`~/.config/s-heppner/base16/themes/`.

## Where things live

| What | Path |
| --- | --- |
| Palette definitions (not in this repo) | `~/.config/s-heppner/base16/themes/<name>.sh` |
| Built-in `terminal` palette | `_BCS_TERMINAL_SGR` in `home/.bashrc_scripts/colors.sh`, `TERMINAL_COLORS` in `mybin/base16-tmux` |
| Loader (bash) | `home/.bashrc_scripts/colors.sh` |
| Loader (tmux) | `mybin/base16-tmux`, wired up in `home/.tmux.conf` |
| Active palette (per machine) | `${XDG_STATE_HOME:-~/.local/state}/base16-theme` |
| Hooks (per machine, not in this repo) | `~/.config/s-heppner/base16/hooks.d/` |

`themes/` and `hooks.d/` are real directories, so that several repos can add
files to them. The deploy script creates them empty. The *active choice* is
stored per machine outside the repo, so switching never dirties it. If the
active palette is not installed, bash and tmux fall back to `terminal`.

## Switching the palette

```bash
base16-color-scheme            # or `list` — show installed palettes (* = active)
base16-color-scheme current    # print the active palette name
base16-color-scheme set nord   # switch (persists across shells)
base16-color-scheme terminal   # back to the terminal's own colors
base16-color-scheme nord       # shorthand for `set`
```

Switching re-colors the current shell (prompt, `ls`) immediately and, if run
inside tmux, reloads the tmux status bar too. Then it runs the hooks.

## Hooks

Hooks let other configs follow the palette, for example a desktop theme. A hook
is an executable in `~/.config/s-heppner/base16/hooks.d/` (or
`$BASE16_HOOKS_DIR`). `base16-color-scheme set <name>` runs every hook, in name
order:

- as `<hook> <name>`, in a subshell,
- with `BASE00`–`BASE0F` of the new palette exported (6 hex digits, no `#`).

Hooks run only on a switch, never at shell start. A switch to `terminal` runs
no hooks, because it has no hex values to give them. A hook that fails prints a
warning, and the switch still succeeds. Files that are not executable (for
example a README) are ignored.

The hooks folder and each hook must be owned by you and must not be
world-writable, otherwise they are skipped with a warning. Group-writable is
accepted only when the group is your own private group (same name as your user,
the default with a umask of `002`). Symlinks are allowed; the check applies to
their target.

## The 16 slots

Each palette file declares `BASE00`–`BASE0F` as 6-digit RGB hex (no `#`).
A palette with a missing or invalid value is refused.
Roles follow the base16 styling guidelines:

| Slot | Role | Semantic `COLOR_*` |
| --- | --- | --- |
| `base00` | Default background | `COLOR_BACKGROUND` |
| `base01` | Lighter background (status bars) | — |
| `base02` | Selection background | — |
| `base03` | Comments, muted / grey accents | — |
| `base04` | Dark foreground | — |
| `base05` | Default foreground | `COLOR_TEXT` |
| `base06` | Light foreground | — |
| `base07` | Light background | — |
| `base08` | Red | `COLOR_RED` |
| `base09` | Orange | `COLOR_ORANGE` |
| `base0A` | Yellow | `COLOR_YELLOW` (alias `COLOR_GOLD`) |
| `base0B` | Green | `COLOR_GREEN` |
| `base0C` | Cyan | `COLOR_CYAN` |
| `base0D` | Blue | `COLOR_BLUE` |
| `base0E` | Purple | `COLOR_PURPLE` (alias `COLOR_MAGENTA`) |
| `base0F` | Brown | `COLOR_BROWN` |

In bash, every slot is also available raw as `COLOR_BASE00`…`COLOR_BASE0F`.
In tmux, every slot is a user option `#{@base16_00}`…`#{@base16_0F}`.

## The `terminal` palette

`terminal` has no file and no hex values. It maps each slot to one of the
terminal's 16 ANSI colors, as the inverse of the usual base16 terminal mapping
(ANSI 0–15 = `base` 00 08 0B 0A 0D 0E 0C 05 03 08 0B 0A 0D 0E 0C 07). So if
the terminal itself is colored from a base16 palette, for example by a hook on
the desktop, `terminal` shows that palette, also over SSH on a machine that
has no palette files.

| Slot | bash (SGR) | tmux |
| --- | --- | --- |
| `base00` | `30` (background: `49`, the default) | `default` |
| `base01`, `base02`, `base03` | `90` | `brightblack` |
| `base04` | `37` | `white` |
| `base05` | `39` (the default foreground) | `default` |
| `base06`, `base07` | `97` | `brightwhite` |
| `base08` | `31` | `red` |
| `base09` | `91` | `brightred` |
| `base0A` | `33` | `yellow` |
| `base0B` | `32` | `green` |
| `base0C` | `36` | `cyan` |
| `base0D` | `34` | `blue` |
| `base0E` | `35` | `magenta` |
| `base0F` | `31` | `red` |

The slots without an ANSI color of their own take the nearest one, so orange
(`base09`) shows as bright red. A palette file named `terminal.sh` is ignored.

## Adding a palette

Put a new file into `~/.config/s-heppner/base16/themes/`, e.g. `my-palette.sh`,
or keep it in another repo and link it there. Do not add it to this repo. It
declares all 16 slots as 6-digit RGB hex (the values below are placeholders):

```sh
# base16 my-palette
BASE00="000000"; BASE01="111111"; BASE02="222222"; BASE03="333333"
BASE04="cccccc"; BASE05="dddddd"; BASE06="eeeeee"; BASE07="ffffff"
BASE08="ff0000"; BASE09="ff8800"; BASE0A="ffff00"; BASE0B="00ff00"
BASE0C="00ffff"; BASE0D="0000ff"; BASE0E="ff00ff"; BASE0F="884400"
```

The file name (without `.sh`) is the palette name — use lowercase letters,
digits and hyphens only. It is picked up automatically; switch to it with
`base16-color-scheme set my-palette`. Any base16 scheme can be used by filling in
its `base00`–`base0F` hex values; ready-made schemes are collected in
[tinted-theming/schemes](https://github.com/tinted-theming/schemes).
