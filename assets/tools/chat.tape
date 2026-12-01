# The README clip of a chat: in lt --demo you ask @coder for a change, its
# reply streams in with the file it read, and you answer the question it
# asked on a card (esc leaves the message box, tab moves to the chat, 2
# picks the second option). The demo backend only (in memory), with a
# throwaway data dir and the file secret backend. scripts/record-tapes.sh
# records it, and its dark variant, for a release.

Output assets/lt-chat-light.gif

Set Shell "bash"
Set FontFamily "Menlo"
Set FontSize 13
Set Width 1000
Set Height 560
Set Padding 14
Set Framerate 12
Set TypingSpeed 60ms
Set Theme { "name": "pollen-light", "background": "#ffffff", "foreground": "#2b2118", "cursor": "#8a5a00", "selection": "#f3e3c0", "black": "#2b2118", "red": "#b3261e", "green": "#2e7d32", "yellow": "#8a5a00", "blue": "#1f5fa8", "magenta": "#7b4fb0", "cyan": "#1f6f78", "white": "#f4f1ea", "brightBlack": "#6b6157", "brightRed": "#b3261e", "brightGreen": "#2e7d32", "brightYellow": "#8a5a00", "brightBlue": "#1f5fa8", "brightMagenta": "#7b4fb0", "brightCyan": "#1f6f78", "brightWhite": "#ffffff" }

Hide
Type "export LT_DATA_DIR=$(mktemp -d) LIGUS_SECRET_BACKEND=file PATH=$PWD/target/debug:$PATH PS1='$ '; clear" Enter
Sleep 300ms
Show

Type "lt --demo --theme light" Sleep 400ms Enter
Sleep 2s
# The cursor starts in the message box.
Type "@coder make the checkout timeout configurable" Sleep 500ms Enter
# The reply streams in, with the tool call it made.
Sleep 5s
# Answer the card: leave the message box, move to the chat, pick option 2.
Escape Sleep 400ms
Tab Sleep 800ms
Type "2"
Sleep 3s
Hide
Type "q" Sleep 300ms Type "y"
Sleep 500ms
Type "rm -rf $LT_DATA_DIR" Enter
