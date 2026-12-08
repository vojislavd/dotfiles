# General
alias vim="nvim"
aliases() {
  nvim $DOTFILES/.bash_aliases
}
alias ..="cd .."
cod() {
  cd $CODE
}
dotfiles-install() {
  $DOTFILES/install
}
dotfiles() {
  cd $DOTFILES
}
docs() {
    cd $DOCS
}
todo() {
    nvim $DOCS/todo.txt
}

# Git aliases
alias gst="git status"
alias cm="git add . && git commit -m"
alias diff="git diff"
alias pushm="git push -u origin main"
alias reflog="git reflog"
alias grst="git restore ."

