#!/usr/bin/env bats
# @file tests/template/claude-settings.bats
# @brief The Claude Code settings template renders to valid JSON with ai.yaml plugins.

load '../test_helpers/load.bash'
load '../test_helpers/templates.bash'

@test "settings enable global plugins and only register disabled ones" {
  run render_chezmoi_template "$DOTFILES_ROOT/home/dot_claude/settings.json.tmpl"
  assert_success

  run jq -r '(.enabledPlugins | keys[]), (.extraKnownMarketplaces | keys[] | "marketplace:" + .)' <<<"$output"
  assert_success
  assert_line 'catppuccin@claude-themes'
  refute_line 'ponytail@ponytail'
  assert_line 'marketplace:ponytail'
  refute_line 'marketplace:claude-plugins-official'
}
