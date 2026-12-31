---
name: Countable spread forces finiteness in countably compact extremally disconnected Hausdorff spaces
kind: implication
hypotheses: [countable-spread, countably-compact, extremally-disconnected, t2]
conclusion: finite
status: lean
lean: TopologyByExample.ExtremalCompactness.finite_spread
---
## Statement

Every [countably compact](../properties/countably-compact.md),
[extremally disconnected](../properties/extremally-disconnected.md)
Hausdorff space of [countable spread](../properties/countable-spread.md) is finite.

## Proof

Apply the [finiteness theorem for countably compact subsets](countable-spread-extremally-disconnected-finite-subsets.md)
to the whole space. $\blacksquare$
