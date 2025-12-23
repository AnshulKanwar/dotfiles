printf "\033]777;notify;Claude Code;Claude needs attention\007"
osascript -e 'display notification "Claude needs attention" with title "Claude Code"'
echo 'ran' >> text.txt
