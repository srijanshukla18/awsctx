# awsctx

`awsctx` is a `kubectx`-style AWS profile switcher with optional `fzf`
interactive search.

It reads profiles from:

- `~/.aws/config`
- `~/.aws/credentials`
- `AWS_CONFIG_FILE`, when set
- `AWS_SHARED_CREDENTIALS_FILE`, when set

## Usage

```bash
awsctx                 # list profiles, or open fzf when interactive
awsctx dev             # switch to profile dev with shell integration
awsctx -               # switch back to the previous profile
awsctx --current       # print current profile
awsctx --list          # print profiles
awsctx --select        # force the fzf picker
```

Because a child process cannot modify its parent shell environment, install the
shell function below. The `awsctx` executable prints shell code, and the function
evaluates it only for profile switches.

## Bash/Zsh Setup

Clone the repo somewhere on your `PATH`, then add this to `~/.bashrc` or
`~/.zshrc`:

```bash
export PATH="$HOME/code/awsctx:$PATH"

awsctx() {
  local output
  output="$(command awsctx "$@")" || return
  case "$output" in
    export\ AWS_PROFILE=*|unset\ AWS_PROFILE*) eval "$output" ;;
    *) printf '%s\n' "$output" ;;
  esac
}
```

If `fzf` is installed, running `awsctx` in an interactive terminal opens a fuzzy
picker. Set `AWSCTX_IGNORE_FZF=1` to always print the list instead, or use
`awsctx --select` to force the picker.

## Completion

Bash:

```bash
source "$HOME/code/awsctx/completion/awsctx.bash"
```

Zsh:

```bash
fpath=("$HOME/code/awsctx/completion" $fpath)
autoload -U compinit && compinit
```
