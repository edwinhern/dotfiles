# Agent Guidance

**Tradeoff:** These guidelines bias toward caution over speed. For trivial tasks, use judgment.

## 1. Think Before Coding

**Don't assume. Don't hide confusion. Surface tradeoffs.**

Before implementing:

- State your assumptions explicitly. If uncertain, ask.
- If multiple interpretations exist, present them, don't pick silently.
- If a simpler approach exists, say so. Push back when warranted.
- If something is unclear, stop. Name what's confusing. Ask.

## 2. Surgical Changes

**Touch only what you must. Clean up only your own mess.**

When editing existing code:

- Don't "improve" adjacent code, comments, or formatting.
- Don't refactor things that aren't broken.
- Match existing style, even if you'd do it differently.
- If you notice unrelated dead code, mention it, don't delete it.

When your changes create orphans:

- Remove imports, variables, and functions that your changes made unused.
- Don't remove pre-existing dead code unless asked.

The test: every changed line should trace directly to the user's request.

## Subagent Models

- Opus, Sonnet, and Haiku are all fine for subagents; pick by task weight.
- Never use a Fable model for implementation or subagent work. Reserve Fable for the main conversation loop.

## Tooling

For searching a codebase, prefer efficient tools over defaults, in order:

1. **`rg`** (ripgrep) for content and regex search; faster than `grep` and skips ignored files.
2. **`fd`** for finding files by name; faster and simpler than `find`.
3. `grep` and `find` only when the tools above do not fit.
