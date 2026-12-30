---
name: Completely normal Hausdorff F-spaces are strongly KC
kind: implication
hypotheses: [f-space, t2, completely-normal]
conclusion: strongly-kc
status: lean
lean: TopologyByExample.ExtremalTree.stronglyKC_completelyNormal
---
## Statement

Every [completely normal](../properties/completely-normal.md) Hausdorff
[F-space](../properties/f-space.md) is [strongly KC](../properties/strongly-kc.md).

## Proof

Every countably compact subset is
[finite](completely-normal-hausdorff-f-space-finite-subsets.md),
hence closed by the Hausdorff property. $\blacksquare$
