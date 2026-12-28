---
name: Strong star-compactness from dense isolated points and finite cellularity
kind: implication
hypotheses: [countably-many-regular-open-sets, dense-isolated-points]
conclusion: strongly-star-compact
status: lean
lean: TopologyByExample.CountablyManyRegularOpenSets.stronglyStarCompact
---
## Statement

A space with [countably many regular open sets](../properties/countably-many-regular-open-sets.md)
and [dense isolated points](../properties/dense-isolated-points.md)
is [strongly star-compact](../properties/strongly-star-compact.md).

## Proof

The isolated singletons are pairwise disjoint nonempty open sets,
so [only finitely many exist](finite-regular-open-algebra.md).
The isolated points meet every nonempty member of any open cover,
so their star is the whole space. $\blacksquare$
