# -*- mode: zsh; sh-indentation: 4; indent-tabs-mode: nil; sh-basic-offset: 4; -*-
# vim: ft=zsh tw=120 sw=4 sts=4 et foldmarker=[[[,]]]

# Skip if `fnm` is not installed.
(( ${+commands[fnm]} )) || return

typeset -gU path

#export FNM_LOGLEVEL='info'
#export FNM_ARCH='x64'
#export FNM_NODE_DIST_MIRROR='https://nodejs.org/dist'

export FNM_DIR="${FNM_DIR:-${XDG_DATA_DIR:-${HOME}/.local/share}/fnm}"
export NVM_DIR="${NVM_DIR:-${FNM_DIR}}"

export FNM_RESOLVE_ENGINES="${FNM_RESOLVE_ENGINES:-true}"
export FNM_COREPACK_ENABLED="${FNM_COREPACK_ENABLED:-false}"
export FNM_VERSION_FILE_STRATEGY="${FNM_VERSION_FILE_STRATEGY:-recursive}"

export FNM_MULTISHELL_PATH="/run/user/${EUID}/fnm_multishells/$$"

# Ensure symlink exists.
if [[ ! -L "${FNM_MULTISHELL_PATH}" ]]; then
    mkdir -p "${FNM_MULTISHELL_PATH:h}"
    ln -s "${FNM_DIR}/aliases/default" "${FNM_MULTISHELL_PATH}"
fi

# Add node to path.
path+=( "${FNM_MULTISHELL_PATH}/bin" )

# QoL alias.
alias nvm='fnm'
