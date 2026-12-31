---
name: Countably compact functionally Hausdorff F-spaces of countable spread are finite
kind: implication
hypotheses: [f-space, functionally-hausdorff, countable-spread, countably-compact]
conclusion: finite
status: lean
lean: TopologyByExample.ExtremalTree.finite_spread
---
## Statement

Every [countably compact](../properties/countably-compact.md)
[functionally Hausdorff](../properties/functionally-hausdorff.md)
[F-space](../properties/f-space.md) of [countable spread](../properties/countable-spread.md)
is finite.

## Proof

Apply the [finiteness theorem for countably compact subsets](countable-spread-functionally-hausdorff-f-space-finite-subsets.md)
to the whole space. $\blacksquare$
