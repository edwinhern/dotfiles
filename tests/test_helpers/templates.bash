#!/usr/bin/env bash
# @file templates.bash
# @brief Shared chezmoi template-rendering helpers for tests/template/*.bats.
#        Provides the source dir and a single render function.
#
# Load AFTER load.bash so DOTFILES_ROOT is already exported:
#   load '../test_helpers/load.bash'
#   load '../test_helpers/templates.bash'

# Chezmoi source directory shared by every template test.
SOURCE_DIR="$DOTFILES_ROOT/home"
export SOURCE_DIR

# @description Render a chezmoi template from SOURCE_DIR.
# @arg $1 string Absolute path to the template file.
render_chezmoi_template() {
  mise exec -- chezmoi execute-template --source "$SOURCE_DIR" <"$1"
}
