---
name: Extremally disconnected Hausdorff spaces of countable spread are strongly KC
kind: implication
hypotheses: [countable-spread, extremally-disconnected, t2]
conclusion: strongly-kc
status: lean
lean: TopologyByExample.ExtremalCompactness.stronglyKC_spread
---
## Statement

Every [extremally disconnected](../properties/extremally-disconnected.md)
Hausdorff space of [countable spread](../properties/countable-spread.md)
is [strongly KC](../properties/strongly-kc.md).

## Proof

Every countably compact subset is
[finite](countable-spread-extremally-disconnected-finite-subsets.md).
Finite subsets of Hausdorff spaces are closed. $\blacksquare$
