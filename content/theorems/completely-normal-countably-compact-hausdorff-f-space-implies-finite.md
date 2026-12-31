---
name: Countably compact completely normal Hausdorff F-spaces are finite
kind: implication
hypotheses: [f-space, t2, completely-normal, countably-compact]
conclusion: finite
status: lean
lean: TopologyByExample.ExtremalTree.finite_completelyNormal
---
## Statement

Every [countably compact](../properties/countably-compact.md)
[completely normal](../properties/completely-normal.md) Hausdorff
[F-space](../properties/f-space.md) is finite.

## Proof

Apply the [finiteness theorem for countably compact subsets](completely-normal-hausdorff-f-space-finite-subsets.md)
to the whole space. $\blacksquare$
