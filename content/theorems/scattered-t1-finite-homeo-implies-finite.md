---
name: Scattered T₁ spaces with a finite homeomorphism group are finite
kind: implication
hypotheses: [scattered, t1, finite-homeomorphism-group]
conclusion: finite
status: lean
lean: TopologyByExample.HomeoGroups.scattered_t1_finiteHomeo_finite
---
## Statement

Every [scattered](../properties/scattered.md) [T₁](../properties/t1.md) space with a
[finite homeomorphism group](../properties/finite-homeomorphism-group.md)
is [finite](../properties/finite.md).

## Proof

Every nonempty open set has a relatively isolated point by scatteredness.
Since the set is open, that point is isolated in the whole space.

Thus the isolated points are dense. If the space were infinite,
there would be infinitely many isolated points, since finite sets
are closed. Any two isolated points can be interchanged while fixing
all other points because their singletons are clopen.
Swapping one chosen isolated point in turn with each of the
others gives infinitely many distinct homeomorphisms, a contradiction. $\blacksquare$
