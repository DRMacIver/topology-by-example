@AGENTS.md

# Claude Code: additional notes

`AGENTS.md` (imported above) is the project guide for every agent and holds all the rules. These notes only say
how its working method maps onto Claude Code's subagents.

- Do work in the main session when that is the quickest route. Delegate when it buys something: parallel
  parcels, wide searches or long builds that would flood the main context, and independent checks.
- Choose each subagent's model to fit the task. Small models (Haiku included) suit mechanical work and also
  formalising a clear informal proof in Lean; keep the strongest model for finding the mathematics and for the
  checking pass.
- An independent check (of the mathematics of prose, of a proof, of a review finding) goes to a fresh agent
  that is given the material and not the conclusion. A forked agent inherits this session's reasoning, so it
  suits continuing work but never counts as the independent pass.
