# Musgo over SSH: colours are drawn by the terminal on the machine you connect from.
# Add this to the server's ~/.zshrc: on SSH login it sends the Musgo palette to your
# terminal (OSC 4/10/11/12) and asks it to restore its own palette on exit.
if [[ -n $SSH_CONNECTION && -o interactive && -t 1 && $TERM != linux && -z $TMUX ]]; then
    _musgo=(2a2a22 bb6c60 849a6a b89a62 74909a a69485 6a978a c4c2b4
            575447 c28b82 98a785 bfaa83 8ea2a9 b5a99f 85a59c ece9de)
    for i in {1..16}; do printf '\e]4;%d;#%s\a' $((i-1)) $_musgo[i]; done
    printf '\e]10;#d6d3c4\a\e]11;#1a1914\a\e]12;#98a785\a'
    unset _musgo i
    zshexit() { printf '\e]104\a\e]110\a\e]111\a\e]112\a'; }
fi
