# Enable mouse support in less if the installed binary supports --mouse.
# Caches the capability check and invalidates it automatically when less is updated.
() {
  (( ${+commands[less]} )) || return 0

  local cache_dir="${XDG_CACHE_HOME:-${HOME}/.cache}/zimfw"
  local cache_file="${cache_dir}/less-mouse.zsh"

  if [[ ! -r "${cache_file}" || "${commands[less]}" -nt "${cache_file}" ]]; then
    mkdir -p "${cache_dir}" 2>/dev/null || return 0
    if command less --mouse --version &>/dev/null; then
      print -r -- "export LESS='--ignore-case --jump-target=4 --LONG-PROMPT --mouse --quit-if-one-screen --RAW-CONTROL-CHARS --wheel-lines=3'" >| "${cache_file}"
    else
      print -r -- "# less does not support --mouse" >| "${cache_file}"
    fi
  fi

  source "${cache_file}"
}
