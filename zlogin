# Login shells that aren't interactive (`zsh -lc`, how GUI apps read PATH)
# skip zshrc, so they get the environment here. Interactive ones already
# have it from zshrc.
[[ -o interactive ]] || source ~/.zsh/environment
