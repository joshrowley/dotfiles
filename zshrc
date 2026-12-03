source ~/.zsh/environment

# History: big, timestamped, shared across tabs and panes.
HISTFILE=~/.zsh_history
HISTSIZE=100000               # Number of commands in memory
SAVEHIST=100000               # Number of commands saved to file
setopt EXTENDED_HISTORY       # Save when each command ran
setopt SHARE_HISTORY          # Write each command as it runs and read other sessions'
setopt HIST_IGNORE_ALL_DUPS   # Ignore duplicated commands
setopt HIST_IGNORE_SPACE      # A command that starts with a space isn't saved
setopt HIST_REDUCE_BLANKS     # Remove superfluous blanks
setopt HIST_VERIFY            # Edit command before executing from history

# Behave like bash where zsh would trip up a pasted command:
setopt INTERACTIVE_COMMENTS   # `cmd  # note` works at the prompt
unsetopt NOMATCH              # an unmatched ? or [ ] (a URL, rake task[arg]) is passed as typed

# Completion: menu on the second tab, and lowercase matches uppercase.
autoload -Uz compinit && compinit
zstyle ':completion:*' menu select
zstyle ':completion:*' matcher-list 'm:{a-z}={A-Za-z}'
[ -f /opt/homebrew/share/google-cloud-sdk/completion.zsh.inc ] && . /opt/homebrew/share/google-cloud-sdk/completion.zsh.inc
[ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"

# Keys: emacs style, and up/down search history for what's already typed.
bindkey -e
autoload -Uz up-line-or-beginning-search down-line-or-beginning-search
zle -N up-line-or-beginning-search
zle -N down-line-or-beginning-search
bindkey '^[[A' up-line-or-beginning-search
bindkey '^[[B' down-line-or-beginning-search
bindkey '^[OA' up-line-or-beginning-search
bindkey '^[OB' down-line-or-beginning-search

source ~/.zsh/aliases
source ~/.zsh/prompt
source ~/.zsh/functions
source ~/.zsh/rex

# Switch Node version when a folder has an .nvmrc.
if (( $+functions[nvm_find_nvmrc] )); then
  load-nvmrc() {
    local nvmrc_path
    nvmrc_path="$(nvm_find_nvmrc)"

    if [ -n "$nvmrc_path" ]; then
      local nvmrc_node_version
      nvmrc_node_version=$(nvm version "$(cat "${nvmrc_path}")")

      if [ "$nvmrc_node_version" = "N/A" ]; then
        nvm install
      elif [ "$nvmrc_node_version" != "$(nvm version)" ]; then
        nvm use
      fi
    elif [ -n "$(PWD=$OLDPWD nvm_find_nvmrc)" ] && [ "$(nvm version)" != "$(nvm version default)" ]; then
      echo "Reverting to nvm default version"
      nvm use default
    fi
  }
  add-zsh-hook chpwd load-nvmrc
  load-nvmrc
fi

export GPG_TTY=$TTY

# Suggestions from history as you type, and colors for what you've typed, when
# Homebrew has them: brew install zsh-autosuggestions zsh-syntax-highlighting
# (syntax highlighting has to load last).
for plugin in zsh-autosuggestions zsh-syntax-highlighting; do
  [ -f /opt/homebrew/share/$plugin/$plugin.zsh ] && source /opt/homebrew/share/$plugin/$plugin.zsh
done
unset plugin

# Machine-specific aliases and settings, not tracked. Falls back to bash's
# while both shells are set up.
if [ -f ~/.zsh/local ]; then source ~/.zsh/local
elif [ -f ~/.bash/local ]; then source ~/.bash/local
fi
