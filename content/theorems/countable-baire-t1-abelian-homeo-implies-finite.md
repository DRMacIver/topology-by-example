---
name: Countable Baire T₁ spaces with an abelian homeomorphism group are finite
kind: implication
hypotheses: [countable, baire, t1, abelian-homeomorphism-group]
conclusion: finite
status: lean
lean: TopologyByExample.HomeoGroups.countable_baire_t1_abelian_finite
---
## Statement

Every [countable](../properties/countable.md) [Baire](../properties/baire.md)
[T₁](../properties/t1.md) space with an
[abelian homeomorphism group](../properties/abelian-homeomorphism-group.md)
is [finite](../properties/finite.md).

## Proof

Each non-isolated point has a closed singleton with empty interior.
The complements of these singletons form a countable family of dense
open sets. Their intersection is dense by the Baire property.

Thus the isolated points are dense. If the space were infinite,
there would be infinitely many isolated points, since finite sets
are closed. Any two isolated points can be interchanged while fixing
all other points because their singletons are clopen.
For three distinct isolated points $a,b,c$, the transpositions
$(a\,b)$ and $(a\,c)$ do not commute, a contradiction. $\blacksquare$
