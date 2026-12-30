---
name: Countably compact subsets of completely normal extremally disconnected Hausdorff spaces
kind: general
concerns:
  properties: [completely-normal, extremally-disconnected, t2, countably-compact]
status: lean
lean: TopologyByExample.ExtremalCompactness.finite_of_completelyNormal
---
## Statement

Every [countably compact](../properties/countably-compact.md) subset of a
[completely normal](../properties/completely-normal.md),
[extremally disconnected](../properties/extremally-disconnected.md) Hausdorff
space is finite.

## Proof

An infinite such subset would contain
[a discrete family in the closure of a sequence](discrete-continuum-in-countably-compact-subsets.md),
indexed by all subsets of $\mathbb N$. The
[bound from complete normality](complete-normality-discrete-powerset-bound.md)
rules this out. $\blacksquare$
