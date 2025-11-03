#--------------------------------------> Bang Bang command <--------------------------------------
function __history_previous_command
    switch (commandline -t)
        case "!"
            commandline -t $history[1]
            commandline -f repaint
        case "*"
            commandline -i !
    end
end

function __history_previous_command_arguments
    switch (commandline -t)
        case "!"
            commandline -t ""
            commandline -f history-token-search-backward
        case "*"
            commandline -i '$'
    end
end
bind ! __history_previous_command
bind '$' __history_previous_command_arguments
#--------------------------------------> End of bang bang <--------------------------------------

function postexec_test --on-event fish_postexec
    echo
end

#--------------------------------------> Greeting <--------------------------------------

# function fish_greeting
#     echo Hello $USER!
#     echo You logged in to $hostname at (set_color yellow; date +%T; set_color normal)
# end

#-------------------------------------->  Vim config switcher <--------------------------------------

function astronvim
    env NVIM_APPNAME=astronvim nvim
end

function vanvim
    env NVIM_APPNAME=vanvim nvim
end

function chad
    env NVIM_APPNAME=nvim.chad nvim
end

function kvim
    env NVIM_APPNAME=nvim.bak nvim
end

function nvims
    set items astronvim nvchad lvim kvim
    set config (printf "%s\n" $items | fzf --prompt=" Neovim Config  " --height=~50% --layout=reverse --border --exit-0)
    if [ -z $config ]
        echo "Nothing selected"
        return 0
    else if [ $config = default ]
        set config ""
    end
    env NVIM_APPNAME=$config nvim $argv
end

bind \ca nvims

# colorscript -r

#--------------------------------------> Alias for direcotry <--------------------------------------

alias ls "eza --icons --git --group-directories-first"
alias la "eza -a --icons --git --group-directories-first"
alias lt "eza -lah --icons --color  --no-user --git -T -L 3 --ignore-glob=".git" --group-directories-first"
function lf
    if test -n "$TMUX"
        tmux new-window yazi
    else
        yazi
    end
end
#alias lt "eza -lah --color automatic -T -L 2 --git --icons --group-directories-first --no-user"

#--------------------------------------> userful alias <--------------------------------------

# Vivaldi with Wayland support for niri
alias vivaldi "/usr/bin/vivaldi-stable --enable-features=UseOzonePlatform --ozone-platform=wayland"
alias vivaldi-snapshot "/usr/bin/vivaldi-snapshot --enable-features=UseOzonePlatform --ozone-platform=wayland"

# AI Chatbots quick access
alias ai "~/.config/waybar/scripts/ai-chatbots.sh --menu"
alias gemini "~/.config/waybar/scripts/ai-chatbots.sh gemini"
alias perplexity "~/.config/waybar/scripts/ai-chatbots.sh perplexity"
alias chatgpt "~/.config/waybar/scripts/ai-chatbots.sh chatgpt"
alias claude "~/.config/waybar/scripts/ai-chatbots.sh claude"
alias ask "~/.config/waybar/scripts/ai-chatbots.sh custom"

alias lvim "env NVIM_APPNAME=lazyvim nvim"
alias tvim "env NVIM_APPNAME=testvim nvim"
alias kvim "env NVIM_APPNAME=nvim-bak nvim"
alias .. "cd .."
alias ... "cd ../.."
alias .... "cd ../../.."
alias ..... "cd ../../../.."
alias e thunar
alias x exit
alias lg lazygit
abbr rt trash
abbr uvr "uv run"
alias ggu "git config --get user.name"
alias vi "NVIM_APPNAME=vanvim nvim"
alias nvd neovide
alias hvd "env -u WAYLAND_DISPLAY neovide --multigrid"
alias ffetch "fastfetch --config ~/.config/fastfetch/22.jsonc"

#--------------------------------------> nmcli options <--------------------------------------

#alias cw "echo 'nmcli device wifi connect SSID password PW'"
alias wl "nmcli device wifi list"
alias sw "nmcli device wifi show"

#--------------------------------------> misc aliases <--------------------------------------

# alias clr "clear && neofetch --config ~/.config/neofetch/config.small.conf --ascii_distro arch_small"
alias clr "clear && neofetch"
# alias clr "echo -en '\x1b[2J\x1b[1;1H' ; echo; echo; seq 1 (tput cols) | sort -R | spark | lolcat; echo; echo"
alias ttc "tty-clock -SsctC5"
alias rr "curl -s -L https://raw.githubusercontent.com/keroserene/rickrollrc/master/roll.sh | bash"
abbr cc "qtile cmd-obj -o widget wifiicon -f eval -a 'self.is_connected' && qtile cmd-obj -o widget wifiicon -f eval -a 'self.check_connection()'"
abbr scrkey "screenkey -s small --opacity 0.6 -p fixed -g 30%x7%+69%-2%"
abbr discfix "curl https://raw.githubusercontent.com/fuwwy/Discord-Screenshare-Linux/main/scripts/install.sh -sSfL | bash -c" #Wayland fix for screensharing on discord using pipewire
abbr sdwm "startx ~/.config/chadwm/scripts/run.sh"

#--------------------------------------> tmux options <--------------------------------------

alias dot "tmux-sessionizer ~/.dotfiles"
alias tns "tmux new -s"
alias tas "tmux attach -t"
alias tls "tmux list-sessions"
alias tds "tmux detach"

bind \cf tmux-sessionizer

#--------------------------------------> PATH <--------------------------------------

# Wayland support for Chromium-based browsers
set -gx ELECTRON_OZONE_PLATFORM_HINT wayland
set -gx CHROMIUM_FLAGS "--enable-features=UseOzonePlatform --ozone-platform=wayland"

set PATH "$PATH":"$HOME/.local/scripts/"
set PATH "$PATH":"$HOME/ghostty/zig-out/bin/"
set PATH "$PATH":"$HOME/.local/bin/"
set PATH "$PATH":"$HOME/.local/colorscripts/"
# set PATH "$PATH":"$HOME/.sdkman/candidates/gradle/current/bin/"
set PATH "$PATH":"/usr/local/bin"
set PATH "$PATH":"$HOME/.cargo/bin/"
set PATH "$PATH":"$HOME/.local/share/bob/nvim-bin"
set -gx BROWSER floorp
# set -gx GRIMBLAST_HIDE_CURSOR 0
fish_add_path -g -p $HOME/flutter/bin
#set --export JAVA_HOME (dirname (dirname (readlink -f (which java)))) #[REAL JAVA]

set --export ANDROID_HOME ~/Android/Sdk/
# set PATH "$PATH":"$HOME/.fluttercont/flutter/bin"
set PATH "$PATH":"/opt/android-sdk/platform-tools/"
set PATH "$PATH":"$HOME/Android/Sdk/platform-tools/"
set PATH "$PATH":"$ANDROID_HOME/tools/"
set -gx ANDROID_SDK_ROOT ~/Android/Sdk/
# set PATH "$PATH":"$ANDROID_HOME/platform-tools/"
# export -Ux JAVA_HOME "/usr/bin/java"
## java 11 jdk

# set --export JAVA_HOME /usr/lib/jvm/java-17-openjdk
# set --export JAVA_HOME /usr/lib/jvm/java-11-openjdk
# set --export CM_LAUNCHER (/usr/bin/rofi)

set -e JAVA_OPTS
set -gx PATH $JAVA_HOME $PATH
#--------------------------------------> Load neofetch <--------------------------------------

# echo -en '\x1b[2J\x1b[1;1H' ; echo; echo; seq 1 (tput cols) | sort -R | spark | lolcat; echo; echo
# neofetch --config ~/.config/neofetch/config.small.conf --ascii_distro arch_small
# neofetch

#--------------------------------------> starship <--------------------------------------

starship init fish | source

#--------------------------------------> jump shell <--------------------------------------

zoxide init fish | source

#--------------------------------------> spicetify <--------------------------------------

fish_add_path /home/greed/.spicetify
# Start ssh-agent (and source its output to set environment variables)
# Use -c to get csh-compatible output that 'source' can handle in fish
# ssh-agent -c | source

# Add SSH keys to ssh-agent
# Use ^/dev/null to redirect stderr to /dev/null in fish
ssh-add ~/.ssh/id_ed25519 2>/dev/null
ssh-add ~/.ssh/id_rsa_work 2>/dev/null
#THIS MUST BE AT THE END OF THE FILE FOR platform-tools TO WORK!!!
set PATH "$PATH":"$HOME/Android_Stuff/SDK/platform-tools"

if test -n "$NVIM_LISTEN_ADDRESS"
    set -x MANPAGER "/usr/local/bin/nvr -c 'Man!' -o -"
end
# pnpm
set -gx PNPM_HOME "/home/greed/.local/share/pnpm"
if not string match -q -- $PNPM_HOME $PATH
    set -gx PATH "$PNPM_HOME" $PATH
end
# pnpm end

#--------------------------------------> GitHub Copilot CLI aliases <--------------------------------------

# GitHub Copilot CLI aliases
alias ?? "copilot_what_the_shell"
alias "git?" "copilot_git_assist"
alias "gh?" "copilot_gh_assist"
alias wts "copilot_what_the_shell"
set -x DMS_DISABLE_MATUGEN 1
set -x DMS_DISABLE_MATUGEN 1
# Workflow Menu Launcher
alias wf='bash ~/workflow-menu.sh'
alias workflow='bash ~/workflow-menu.sh'

fish_add_path /home/ameen/.spicetify

#--------------------------------------> Popular Aliases & Abbreviations (YDKWYDK) <--------------------------------------

# Git Power User Shortcuts
abbr -a g git
abbr -a gs "git status"
abbr -a gaa "git add --all"
abbr -a gcm "git commit -m"
abbr -a gp "git push"
abbr -a gpl "git pull"
abbr -a gco "git checkout"
abbr -a gb "git branch"
abbr -a gd "git diff"
abbr -a glo "git log --oneline"
abbr -a gcl "git clone"
abbr -a gst "git stash"
abbr -a gstp "git stash pop"
abbr -a glog "git log --oneline --graph --decorate --all"
abbr -a grb "git rebase"
abbr -a grs "git reset"
abbr -a grsh "git reset --hard"

# Docker Power User Shortcuts
abbr -a d docker
abbr -a dps "docker ps"
abbr -a dpsa "docker ps -a"
abbr -a di "docker images"
abbr -a dex "docker exec -it"
abbr -a dlogs "docker logs -f"
abbr -a drm "docker rm"
abbr -a drmi "docker rmi"
abbr -a dprune "docker system prune -af"
abbr -a dcu "docker compose up -d"
abbr -a dcdown "docker compose down"
abbr -a dcr "docker compose restart"
abbr -a dclogs "docker compose logs -f"

# System Navigation & File Operations
abbr -a l "ls -CF"
abbr -a mkd "mkdir -p"
abbr -a -- - "cd -"  # Previous directory

# Package Manager Shortcuts (Arch/Pacman)
abbr -a paci "sudo pacman -S"
abbr -a pacr "sudo pacman -R"
abbr -a pacu "sudo pacman -Syu"
abbr -a pacs "pacman -Ss"
abbr -a pacq "pacman -Q"
abbr -a pacqi "pacman -Qi"
abbr -a yayins "yay -S"
abbr -a yayrem "yay -R"
abbr -a yayupd "yay -Syu"

# Systemd Management
abbr -a sctl "systemctl"
abbr -a sctls "systemctl status"
abbr -a sctlr "sudo systemctl restart"
abbr -a sctlstart "sudo systemctl start"
abbr -a sctlstop "sudo systemctl stop"
abbr -a sctlen "sudo systemctl enable"
abbr -a sctldis "sudo systemctl disable"
abbr -a jctl "journalctl"
abbr -a jctlf "journalctl -f"
abbr -a jctlu "journalctl -u"

# Productivity & Quick Actions
abbr -a c clear
abbr -a h history
abbr -a j jobs
abbr -a reload "source ~/.config/fish/config.fish"
abbr -a path "echo \$PATH | tr ' ' '\n'"
abbr -a fishconfig "$EDITOR ~/.config/fish/config.fish"
abbr -a fishreload "source ~/.config/fish/config.fish"

# Safety Aliases (interactive mode)
abbr -a cpi "cp -i"
abbr -a mvi "mv -i"
abbr -a rmi "rm -i"

# Networking & Connectivity
abbr -a ports "netstat -tulanp"
abbr -a myip "curl ifconfig.me"
abbr -a localip "ip addr show"
abbr -a ping1 "ping -c 1"
abbr -a ping5 "ping -c 5"

# Process Management
abbr -a psg "ps aux | grep -v grep | grep -i -e VSZ -e"
abbr -a killall "killall -9"
abbr -a meminfo "free -m -l -t"
abbr -a cpuinfo "lscpu"

# Development Shortcuts
abbr -a py python
abbr -a py3 python3
abbr -a pip3i "pip3 install"
abbr -a venv "python -m venv"
abbr -a serve "python -m http.server"

# Tmux Power User
abbr -a tns "tmux new -s"
abbr -a tat "tmux attach -t"
abbr -a tls "tmux list-sessions"
abbr -a tkill "tmux kill-session -t"

# Quick Edit Configs
abbr -a vimrc "$EDITOR ~/.vimrc"
abbr -a nvimrc "$EDITOR ~/.config/nvim/init.lua"
abbr -a bashrc "$EDITOR ~/.bashrc"
abbr -a i3config "$EDITOR ~/.config/i3/config"
abbr -a waybarconfig "$EDITOR ~/.config/waybar/config"

# Archive Operations
abbr -a untar "tar -xvf"
abbr -a targz "tar -czvf"
abbr -a tarxz "tar -xvJf"

# Clipboard (Wayland)
abbr -a pbcopy "wl-copy"
abbr -a pbpaste "wl-paste"

# Modern CLI Tool Replacements
abbr -a cat bat
abbr -a find fd
abbr -a grep rg
abbr -a top btop

# Quick Directory Jumps (Common Locations)
abbr -a cdp "cd ~/PROJECTS"
abbr -a cdc "cd ~/.config"
abbr -a cdd "cd ~/Downloads"
abbr -a cdD "cd ~/Documents"

# Search & Find Shortcuts
abbr -a ff "find . -type f -name"
abbr -a fd "find . -type d -name"
abbr -a fh "history | grep"

# Disk Usage
abbr -a du1 "du -h --max-depth=1"
abbr -a ducks "du -cks * | sort -rn | head"

# Date/Time Shortcuts
abbr -a now "date +%Y%m%d_%H%M%S"
abbr -a nowdate "date +%Y-%m-%d"
abbr -a nowtime "date +%H:%M:%S"

# Quick Server Shortcuts
abbr -a http "python -m http.server"
abbr -a phpserve "php -S localhost:8000"

# Ansible Shortcuts
abbr -a ap "ansible-playbook"
abbr -a ainv "ansible-inventory"

# Kubernetes (if used)
abbr -a k kubectl
abbr -a kgp "kubectl get pods"
abbr -a kgs "kubectl get svc"
abbr -a kgd "kubectl get deployments"
abbr -a kdp "kubectl describe pod"
abbr -a kl "kubectl logs"
abbr -a kx "kubectl exec -it"

# Nix/NixOS (if used)
abbr -a nrs "sudo nixos-rebuild switch"
abbr -a nrt "sudo nixos-rebuild test"
abbr -a nrb "sudo nixos-rebuild boot"
abbr -a nse "nix-shell --run"
abbr -a nfu "nix flake update"

# Lazygit enhancement
abbr -a gg lazygit

# Quick notes
abbr -a note "nvim ~/Documents/quick-notes-\$(date +%Y%m%d).md"

# Weather check
abbr -a weather "curl wttr.in"
abbr -a weatherlocal "curl wttr.in/~YourCity"

#--------------------------------------> Dotfiles Management <--------------------------------------
alias config='/usr/bin/git --git-dir=/home/ameen/.dotfiles/ --work-tree=/home/ameen'
#--------------------------------------> End of Dotfiles Management <--------------------------------------
  
set -Ux PYENV_ROOT $HOME/.pyenv  
fish_add_path $PYENV_ROOT/bin
pyenv init - | source


abbr -a fff "nano ~/.config/fish/config.fish"
abbr -a ffs "source ~/.config/fish/config.fish"

# opencode
fish_add_path /home/ameen/.opencode/bin

# string match -q "$TERM_PROGRAM" "kiro" and . (kiro --locate-shell-integration-path fish)
