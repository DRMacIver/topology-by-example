---
name: Extremally disconnected Hausdorff spaces of countable spread are anticompact
kind: implication
hypotheses: [countable-spread, extremally-disconnected, t2]
conclusion: anticompact
status: lean
lean: TopologyByExample.ExtremalCompactness.anticompact_spread
---
## Statement

Every [extremally disconnected](../properties/extremally-disconnected.md)
Hausdorff space of [countable spread](../properties/countable-spread.md)
is [anticompact](../properties/anticompact.md).

## Proof

Every compact subset is countably compact and therefore
[finite](countable-spread-extremally-disconnected-finite-subsets.md). $\blacksquare$
