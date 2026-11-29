#!/usr/bin/env bats
# @file tests/template/claude-settings.bats
# @brief The Claude Code settings template renders to valid JSON with ai.yaml plugins.

load '../helpers'

@test "settings enable global plugins and only register disabled ones" {
  run -0 render_chezmoi_template "$DOTFILES_ROOT/home/dot_claude/settings.json.tmpl"
  run -0 jq -r '(.enabledPlugins | keys[]), (.extraKnownMarketplaces | keys[] | "marketplace:" + .)' <<<"$output"

  has "$output" 'catppuccin@claude-themes'
  lacks "$output" 'ponytail@ponytail'
  has "$output" 'marketplace:ponytail'
  lacks "$output" 'marketplace:claude-plugins-official'
}
