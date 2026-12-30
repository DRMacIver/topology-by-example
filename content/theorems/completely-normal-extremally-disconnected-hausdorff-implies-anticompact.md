---
name: Completely normal extremally disconnected Hausdorff spaces are anticompact
kind: implication
hypotheses: [completely-normal, extremally-disconnected, t2]
conclusion: anticompact
status: lean
lean: TopologyByExample.ExtremalCompactness.anticompact_normal
---
## Statement

Every [completely normal](../properties/completely-normal.md),
[extremally disconnected](../properties/extremally-disconnected.md)
Hausdorff space is [anticompact](../properties/anticompact.md).

## Proof

Every compact subset is countably compact and therefore
[finite](completely-normal-extremally-disconnected-finite-subsets.md). $\blacksquare$
