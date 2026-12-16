# Sourced by greetd for every session, regardless of login shell.
export EDITOR=nvim
export PATH="$HOME/.local/bin:$PATH"
export SSH_AUTH_SOCK="$HOME/.1password/agent.sock"
# Man pages highlighted by bat. -c makes groff emit overstrike instead of its own
# escape codes, which col -bx strips before bat colors the plain text.
export MANROFFOPT="-c"
export MANPAGER="sh -c 'col -bx | bat --language man --plain'"
