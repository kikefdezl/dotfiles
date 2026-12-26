# ==== oh my zsh ==== 
export ZSH="$HOME/.oh-my-zsh"

# https://github.com/ohmyzsh/ohmyzsh/wiki/Themes for other themes
if [ $HOST = "pi" ] || [ $HOST = "soyo" ]; then
    ZSH_THEME="mrtazz"
else
    ZSH_THEME="kafeitu-nordic"
fi

plugins=( git z )

source $ZSH/oh-my-zsh.sh

# ==== PATH ====
export PATH="$HOME/.cargo/bin:$PATH"

export GOPATH="$HOME/.go"
export PATH="$GOPATH/bin:$PATH"

export PATH="$HOME/.local/bin:$PATH"

# ==== options ====
unsetopt autocd # unsets writing a folder name to auto `cd` into it. I don't like this because it conflicts if you have a binary with the same name
bindkey '^p' up-line-or-beginning-search

# ==== aliases ==== 
source ~/.zsh/aliases.zsh

# ==== envvars ====
export EDITOR="nvim"
export GOOGLE_APPLICATION_CREDENTIALS="/home/kike/.gcp/tooling-ai.json"
export GITLAB_HOST=https://gitlab.robotise.eu

# ==== tokens ====
[ -f ~/.tokens ] && source ~/.tokens  # loads the .tokens file, which exports envvars with sensitive tokens

# ==== functions ====
source ~/.zsh/functions.zsh

# ==== gcloud ====
__remove_gke(){ rm -f "$HOME/.kube/gke_gcloud_auth_plugin_cache" }
gdev(){ __remove_gke && gcloud config configurations activate kike-dev }
gprod(){ __remove_gke && gcloud config configurations activate kike-prod }
gdevops(){ __remove_gke && gcloud config configurations activate kike-devops }
