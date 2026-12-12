---
name: Countable Baire T₁ spaces with a finite homeomorphism group are finite
kind: implication
hypotheses: [countable, baire, t1, finite-homeomorphism-group]
conclusion: finite
status: lean
lean: TopologyByExample.HomeoGroups.countable_baire_t1_finiteHomeo_finite
---
## Statement

Every [countable](../properties/countable.md) [Baire](../properties/baire.md)
[T₁](../properties/t1.md) space with a
[finite homeomorphism group](../properties/finite-homeomorphism-group.md)
is [finite](../properties/finite.md).

## Proof

Each non-isolated point has a closed singleton with empty interior.
The complements of these singletons form a countable family of dense
open sets. Their intersection is dense by the Baire property.

Thus the isolated points are dense. If the space were infinite,
there would be infinitely many isolated points, since finite sets
are closed. Any two isolated points can be interchanged while fixing
all other points because their singletons are clopen.
Swapping one chosen isolated point in turn with each of the
others gives infinitely many distinct homeomorphisms, a contradiction. $\blacksquare$
