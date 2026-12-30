---
name: Completely normal Hausdorff F-spaces are anticompact
kind: implication
hypotheses: [f-space, t2, completely-normal]
conclusion: anticompact
status: lean
lean: TopologyByExample.ExtremalTree.anticompact_completelyNormal
---
## Statement

Every [completely normal](../properties/completely-normal.md) Hausdorff
[F-space](../properties/f-space.md) is [anticompact](../properties/anticompact.md).

## Proof

Compact subsets are countably compact and therefore
[finite](completely-normal-hausdorff-f-space-finite-subsets.md).
$\blacksquare$
