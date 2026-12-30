---
name: Completely normal extremally disconnected Hausdorff spaces are strongly KC
kind: implication
hypotheses: [completely-normal, extremally-disconnected, t2]
conclusion: strongly-kc
status: lean
lean: TopologyByExample.ExtremalCompactness.stronglyKC_normal
---
## Statement

Every [completely normal](../properties/completely-normal.md),
[extremally disconnected](../properties/extremally-disconnected.md)
Hausdorff space is [strongly KC](../properties/strongly-kc.md).

## Proof

Every countably compact subset is
[finite](completely-normal-extremally-disconnected-finite-subsets.md).
Finite subsets of Hausdorff spaces are closed. $\blacksquare$
