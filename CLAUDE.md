@AGENTS.md

# Claude Code: additional rules

`AGENTS.md` (imported above) is the project guide for every agent. These rules apply to Claude Code sessions in
addition.

## Working structure (always)

- The main Claude session may do work directly when that is the quickest
  route: answering questions, reading files, small edits, running checks.
  Delegate to subagents what benefits from it: substantial or parallel
  parcels, wide searches, long builds, and independent checks of work the
  main session wrote.
- Subagents must always run on **opus or a smaller model**. Always set the
  model explicitly; never let a subagent inherit a larger model. Never use
  forked agents.
- Reader-facing prose is written or polished by a Sonnet pass and its mathematical content is checked by Opus;
  a prose rewrite never touches front matter.
