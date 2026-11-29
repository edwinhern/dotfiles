#!/usr/bin/env bats
# @file tests/template/claude-settings.bats
# @brief The Claude Code settings template renders to valid JSON with ai.yaml plugins.

load '../helpers'

@test "settings enable every ai.yaml plugin and register its marketplace" {
  run -0 render_chezmoi_template "$DOTFILES_ROOT/home/dot_claude/settings.json.tmpl"
  run -0 jq -r '(.enabledPlugins | keys[]), (.extraKnownMarketplaces | keys[] | "marketplace:" + .)' <<<"$output"

  has "$output" 'catppuccin@claude-themes'
  has "$output" 'ponytail@ponytail'
  has "$output" 'mattpocock-skills@mattpocock'
  has "$output" 'marketplace:ponytail'
  lacks "$output" 'marketplace:claude-plugins-official'
}
