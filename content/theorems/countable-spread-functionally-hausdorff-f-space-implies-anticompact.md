---
name: Functionally Hausdorff F-spaces of countable spread are anticompact
kind: implication
hypotheses: [f-space, functionally-hausdorff, countable-spread]
conclusion: anticompact
status: lean
lean: TopologyByExample.ExtremalTree.anticompact_spread
---
## Statement

Every [functionally Hausdorff](../properties/functionally-hausdorff.md)
[F-space](../properties/f-space.md) of [countable spread](../properties/countable-spread.md)
is [anticompact](../properties/anticompact.md).

## Proof

Compact subsets are countably compact and therefore
[finite](countable-spread-functionally-hausdorff-f-space-finite-subsets.md).
$\blacksquare$
