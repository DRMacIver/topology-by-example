---
name: Scattered T₁ spaces with an abelian homeomorphism group are finite
kind: implication
hypotheses: [scattered, t1, abelian-homeomorphism-group]
conclusion: finite
status: lean
lean: TopologyByExample.HomeoGroups.scattered_t1_abelian_finite
---
## Statement

Every [scattered](../properties/scattered.md) [T₁](../properties/t1.md) space with an
[abelian homeomorphism group](../properties/abelian-homeomorphism-group.md)
is [finite](../properties/finite.md).

## Proof

Every nonempty open set has a relatively isolated point by scatteredness.
Since the set is open, that point is isolated in the whole space.

Thus the isolated points are dense. If the space were infinite,
there would be infinitely many isolated points, since finite sets
are closed. Any two isolated points can be interchanged while fixing
all other points because their singletons are clopen.
For three distinct isolated points $a,b,c$, the transpositions
$(a\,b)$ and $(a\,c)$ do not commute, a contradiction. $\blacksquare$
