@AGENTS.md

# Claude Code: additional rules

`AGENTS.md` (imported above) is the project guide for every agent. These rules apply to Claude Code sessions in
addition.

## Working structure (always)

- The main Claude session is for **coordinating and planning only**. All
  actual work (reading references, extracting data, writing code, running
  checks) is delegated to subagents.
- Subagents must always run on **opus or a smaller model**. Always set the
  model explicitly; never let a subagent inherit a larger model. Never use
  forked agents.
- Reader-facing prose is written or polished by a Sonnet pass and its mathematical content is checked by Opus;
  a prose rewrite never touches front matter.
