---
name: Complete normality forces finiteness in countably compact extremally disconnected Hausdorff spaces
kind: implication
hypotheses: [completely-normal, countably-compact, extremally-disconnected, t2]
conclusion: finite
status: lean
lean: TopologyByExample.ExtremalCompactness.finite_normal
---
## Statement

Every [completely normal](../properties/completely-normal.md),
[countably compact](../properties/countably-compact.md),
[extremally disconnected](../properties/extremally-disconnected.md) Hausdorff space is finite.

## Proof

Apply the [finiteness theorem for countably compact subsets](completely-normal-extremally-disconnected-finite-subsets.md)
to the whole space. $\blacksquare$
