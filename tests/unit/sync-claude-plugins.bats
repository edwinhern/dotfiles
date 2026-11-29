#!/usr/bin/env bats
# @file tests/unit/sync-claude-plugins.bats
# @brief Script 04 uninstalls only user-scope plugins that settings.json does not enable.

load '../helpers'

setup() {
  export HOME="$BATS_TEST_TMPDIR"
  mkdir -p "$HOME/.claude"
  render_chezmoi_template "$DOTFILES_ROOT/home/.chezmoiscripts/run_onchange_after_04_sync-claude-plugins.sh.tmpl" >"$BATS_TEST_TMPDIR/04.sh"

  # An exported function beats PATH, so the real claude CLI never runs even
  # after the script prepends /opt/homebrew/bin.
  claude() {
    if [ "$1 $2" = "plugin list" ]; then
      printf '%s' '[{"id":"keep@m","scope":"user"},{"id":"drop@m","scope":"user"},{"id":"local@m","scope":"local"},{"id":"s@synced","scope":"synced"},{"id":"x@skills-dir","scope":"user"}]'
    else
      echo "claude $*" >>"$BATS_TEST_TMPDIR/calls"
    fi
  }
  export -f claude
}

@test "uninstalls only user plugins missing from enabledPlugins" {
  echo '{"enabledPlugins":{"keep@m":true}}' >"$HOME/.claude/settings.json"

  run -0 bash "$BATS_TEST_TMPDIR/04.sh"
  [ "$(cat "$BATS_TEST_TMPDIR/calls")" = 'claude plugin uninstall drop@m --scope user --yes' ]
}

@test "missing settings.json aborts without uninstalling anything" {
  run -1 bash "$BATS_TEST_TMPDIR/04.sh"
  [ ! -e "$BATS_TEST_TMPDIR/calls" ]
}
