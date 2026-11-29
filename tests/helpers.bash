#!/usr/bin/env bash
# @file tests/helpers.bash
# @brief Repo root, template rendering, and substring checks for bats tests.

bats_require_minimum_version 1.5.0 # for `run -N`

DOTFILES_ROOT="$(cd "$BATS_TEST_DIRNAME/../.." && pwd)"

# @description Render a chezmoi template from the repo's source dir.
# @arg $1 string Path to the template file.
render_chezmoi_template() {
  mise exec -- chezmoi execute-template --source "$DOTFILES_ROOT/home" <"$1"
}

# @description Fail unless the text contains the substring. Functions instead of
#   bare `[[ ]]` because bash 3.2 (macOS /bin/bash) ignores a failed `[[ ]]` mid-test.
# @arg $1 string Text to search.
# @arg $2 string Substring.
has() { [[ $1 == *"$2"* ]] || { printf 'expected %q in:\n%s\n' "$2" "$1" && return 1; }; }

# @description Fail if the text contains the substring.
# @arg $1 string Text to search.
# @arg $2 string Substring.
lacks() { [[ $1 != *"$2"* ]] || { printf 'unexpected %q in:\n%s\n' "$2" "$1" && return 1; }; }
