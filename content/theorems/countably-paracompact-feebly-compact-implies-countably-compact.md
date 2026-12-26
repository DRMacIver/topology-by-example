---
name: Countably paracompact feebly compact spaces are countably compact
kind: implication
hypotheses: [countably-paracompact, feebly-compact]
conclusion: countably-compact
status: lean
lean: TopologyByExample.FeeblyCompactSpace.countablyCompact
---
## Statement

Every [countably paracompact](../properties/countably-paracompact.md)
[feebly compact](../properties/feebly-compact.md) space is
[countably compact](../properties/countably-compact.md).

## Proof

Given a countable open cover, take a locally finite open refinement covering the space.
[Only finitely many members](feebly-compact-locally-finite.md) of this refinement are nonempty.
For each of them choose an original cover member containing it. These choices give a finite subcover. $\blacksquare$
