---
name: Countably compact normal Hausdorff F-spaces of countable tightness are finite
kind: implication
hypotheses: [f-space, countable-tightness, t2, normal, countably-compact]
conclusion: finite
status: lean
lean: TopologyByExample.ExtremalTree.finite_tight
---
## Statement

Every [countably compact](../properties/countably-compact.md)
[normal](../properties/normal.md) Hausdorff [F-space](../properties/f-space.md)
of [countable tightness](../properties/countable-tightness.md) is finite.

## Proof

Apply the [finiteness theorem for countably compact subsets](normal-hausdorff-countable-tightness-f-space-finite-subsets.md)
to the whole space. $\blacksquare$
