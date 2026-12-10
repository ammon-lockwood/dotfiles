# Only add gem bin dir when ruby/gem is installed
if (( $+commands[gem] )); then
  export PATH="$(gem env home)/bin:$PATH"
fi
