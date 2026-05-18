_awsctx_complete() {
  local cur
  cur="${COMP_WORDS[COMP_CWORD]}"
  COMPREPLY=($(compgen -W "$(command awsctx --list 2>/dev/null)" -- "$cur"))
}

complete -F _awsctx_complete awsctx
