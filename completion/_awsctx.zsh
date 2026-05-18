#compdef awsctx

local -a profiles
profiles=("${(@f)$(command awsctx --list 2>/dev/null)}")
_describe 'AWS profiles' profiles
