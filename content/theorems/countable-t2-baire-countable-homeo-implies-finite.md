---
name: Countable Hausdorff Baire spaces with a countable homeomorphism group are finite
kind: implication
hypotheses: [countable, t2, baire, countable-homeomorphism-group]
conclusion: finite
status: lean
lean: TopologyByExample.HomeoGroups.countable_baire_countableHomeo_finite
---
## Statement

Every [countable](../properties/countable.md) [Hausdorff](../properties/t2.md)
[Baire](../properties/baire.md) space with a [countable homeomorphism
group](../properties/countable-homeomorphism-group.md) is [finite](../properties/finite.md).

## Proof

The isolated points are dense. Otherwise a nonempty open set missing them would be a countable
union of nowhere dense singletons, contrary to the Baire property.

Suppose the set of isolated points is infinite. Every infinite subset $S$ of it can be thinned to
an infinite subset missing a neighbourhood of any prescribed point $p$. Otherwise every
neighbourhood of $p$ contains all but finitely many points of $S$. Then $p$ is its only
accumulation point by Hausdorff separation, so every permutation of $S$ extends by the identity,
contradicting countability of the group.

Enumerate the space and thin successively at each point. Pick one fresh point from each successive
infinite subset. The chosen set is discrete and closed since each point of the space has a
neighbourhood meeting only finitely many chosen points. Again all permutations extend by the
identity, a contradiction.

The dense set of isolated points is therefore finite and closed, so it is the whole space.
$\blacksquare$
