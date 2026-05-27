set -g fish_greeting

set -gx EZA_COLORS "di=38;2;235;219;178"

starship init fish | source

if status is-interactive
  abbr -a ls 'eza --icons --group-directories-first'
  abbr -a ll 'eza -l --icons --git --group-directories-first'
  abbr -a la 'eza -la --icons --git --group-directories-first'
  abbr -a lt 'eza -l --icons --git --group-directories-first -T'
  abbr -a l. 'eza -l --icons --git --group-directories-first -D'
  abbr -a cat 'bat'

  zoxide init fish | source

  bind ctrl-f 'fastfetch --multithreading true'

  abbr -a p 'yay'
  abbr -a ys 'yay -Ss'
  abbr -a yi 'yay -S'
  abbr -a yr 'yay -Rns'
  abbr -a yu 'yay -Syu'
  abbr -a yg 'yay -Syu --devel'
  abbr -a gc 'git clone'
  abbr -a gs 'git status'
  abbr -a gp 'git push'
  abbr -a gl 'git log --oneline --graph'
  abbr -a yz 'yazi'
  abbr -a df 'df -h'
  abbr -a duh 'du -sh * | sort -rh'
end

fish_add_path "$HOME/.npm-global/bin"
fish_add_path "$HOME/.local/bin"
