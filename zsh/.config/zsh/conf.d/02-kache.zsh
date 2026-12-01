# -*- mode: zsh; sh-indentation: 4; indent-tabs-mode: nil; sh-basic-offset: 4; -*-
# vim: ft=zsh tw=120 sw=4 sts=4 et foldmarker=[[[,]]]

# Skip if `kache` is not installed.
(( ${+commands[kache]} )) || return

typeset -gU path

# Put shims at the front of PATH.
path=( "$HOME/.local/lib/kache/shims" "${path[@]}" )

# Set the test runner for the list of triples.
() {
    local triple
    local -a triples=(
        'x86_64-unknown-linux-gnu'
    )

    for triple in "${triples[@]}"; do
        export "CARGO_TARGET_${(U)triple//[.-]/_}_RUNNER"='kache test-runner'
    done
}
