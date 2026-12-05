#!/bin/zsh
# iTerm2 "Semantic History" handler: ⌘-click a path → open it in nvim in a new tab.
# iTerm2 calls this as: iterm_open_in_nvim.sh <file> <line>
file=$1
line=${2:-1}

osascript - "$file" "$line" <<'EOF'
on run argv
  set f to item 1 of argv
  set l to item 2 of argv
  tell application "iTerm2"
    tell current window
      create tab with default profile command "/bin/zsh -lic \"nvim +" & l & " " & quoted form of f & "\""
    end tell
  end tell
end run
EOF
