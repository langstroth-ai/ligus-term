# The README clip of the command palette: lt --demo opens the palette with
# ctrl-k, filters it to the "Inject the clock" proposal and opens it with
# its diff. The demo backend only (in memory), with a throwaway data dir and
# the file secret backend. scripts/record-tapes.sh records it, and its dark
# variant, for a release.

Output assets/lt-palette-light.gif
Set Shell "bash"
Set FontFamily "Menlo"
Set FontSize 13
Set Width 1000
Set Height 560
Set Padding 14
Set Framerate 12
Set TypingSpeed 90ms
Set Theme { "name": "pollen-light", "background": "#ffffff", "foreground": "#2b2118", "cursor": "#8a5a00", "selection": "#f3e3c0", "black": "#2b2118", "red": "#b3261e", "green": "#2e7d32", "yellow": "#8a5a00", "blue": "#1f5fa8", "magenta": "#7b4fb0", "cyan": "#1f6f78", "white": "#f4f1ea", "brightBlack": "#6b6157", "brightRed": "#b3261e", "brightGreen": "#2e7d32", "brightYellow": "#8a5a00", "brightBlue": "#1f5fa8", "brightMagenta": "#7b4fb0", "brightCyan": "#1f6f78", "brightWhite": "#ffffff" }
Hide
Type "export LT_DATA_DIR=$(mktemp -d) LIGUS_SECRET_BACKEND=file PATH=$PWD/target/debug:$PATH PS1='$ '; clear" Enter
Sleep 300ms
Show
Type "lt --demo --theme light" Sleep 400ms Enter
Sleep 2s
# The palette: every action, view, chat, proposal, run and agent.
Ctrl+K
Sleep 1.2s
Type "inject"
Sleep 1.5s
Enter
# The proposal opens with its diff.
Sleep 3s
Hide
Escape Sleep 300ms
Type "q" Sleep 300ms Type "y"
Sleep 500ms
Type "rm -rf $LT_DATA_DIR" Enter
