#!/usr/bin/env bats
# @file statusline.bats
# @brief Behavior tests for home/dot_claude/statusline-command.sh.
#        Pipes fixture JSON into the script (matching Claude Code's runtime contract).
#        Line 1 is status (model, context, cost, rate limit); line 2 is location.

load '../helpers'

STATUSLINE="$DOTFILES_ROOT/home/dot_claude/statusline-command.sh"
FIXTURES="$DOTFILES_ROOT/tests/fixtures/statusline"

@test "renders full payload: model, effort, context, cost, 5h rate limit" {
  run -0 sh "$STATUSLINE" <"$FIXTURES/full-payload.json"
  has "${lines[0]}" 'Opus 4.7'
  has "${lines[0]}" '💪 max'
  has "${lines[0]}" '17%'
  has "${lines[0]}" '$0.42'
  has "${lines[0]}" '5h'
  has "${lines[0]}" '45%'
}

@test "minimal payload: omits rate-limit / cost / effort segments" {
  run -0 env -u CLAUDE_CODE_EFFORT_LEVEL sh "$STATUSLINE" <"$FIXTURES/minimal.json"
  has "${lines[0]}" 'Sonnet 4.6'
  has "${lines[0]}" '5%'
  lacks "$output" '5h'
  lacks "$output" '$'
  lacks "$output" '💪'
}

@test "worktree fixture: surfaces the worktree name segment" {
  run -0 sh "$STATUSLINE" <"$FIXTURES/worktree.json"
  has "${lines[1]}" 'feat-experiment'
}
