---
name: Functionally Hausdorff F-spaces of countable spread are strongly KC
kind: implication
hypotheses: [f-space, functionally-hausdorff, countable-spread]
conclusion: strongly-kc
status: lean
lean: TopologyByExample.ExtremalTree.stronglyKC_spread
---
## Statement

Every [functionally Hausdorff](../properties/functionally-hausdorff.md)
[F-space](../properties/f-space.md) of [countable spread](../properties/countable-spread.md)
is [strongly KC](../properties/strongly-kc.md).

## Proof

Every countably compact subset is
[finite](countable-spread-functionally-hausdorff-f-space-finite-subsets.md),
hence closed by the Hausdorff property. $\blacksquare$
