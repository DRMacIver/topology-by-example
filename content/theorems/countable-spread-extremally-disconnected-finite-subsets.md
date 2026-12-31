---
name: Countably compact subsets of extremally disconnected Hausdorff spaces of countable spread
kind: general
concerns:
  properties: [countable-spread, extremally-disconnected, t2, countably-compact]
status: lean
lean: TopologyByExample.ExtremalCompactness.finite_of_countableSpread
---
## Statement

Every [countably compact](../properties/countably-compact.md) subset of an
[extremally disconnected](../properties/extremally-disconnected.md)
Hausdorff space of [countable spread](../properties/countable-spread.md) is finite.

## Proof

An infinite such subset would contain
[points indexed by the subsets of $\mathbb N$](discrete-continuum-in-countably-compact-subsets.md),
each isolated from all the others by a clopen set. These points are distinct
and form a discrete subspace. Cantor's theorem makes the index set
uncountable, contradicting countable spread. $\blacksquare$
