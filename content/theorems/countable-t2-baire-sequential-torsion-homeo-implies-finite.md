---
name: Countable sequential Hausdorff Baire spaces with a torsion homeomorphism group are finite
kind: implication
hypotheses: [countable, t2, baire, sequential, torsion-homeomorphism-group]
conclusion: finite
status: lean
lean: TopologyByExample.HomeoGroups.countable_baire_sequential_torsion_finite
---
## Statement

Every [countable](../properties/countable.md) [sequential](../properties/sequential.md)
[Hausdorff](../properties/t2.md) [Baire](../properties/baire.md) space with a [torsion
homeomorphism group](../properties/torsion-homeomorphism-group.md) is
[finite](../properties/finite.md).

## Proof

The isolated points are dense. Otherwise a nonempty open set missing them would be a countable
union of nowhere dense singletons, contrary to the Baire property.

An infinite set of isolated points would give a permutation of infinite order, given by the shift
on a subset indexed by $\mathbb Z$. To ensure these permutations extend, first choose the set as
follows.

If the set of isolated points is infinite and closed, take the whole set. Otherwise, assuming it
infinite, take the range of an injective sequence of isolated points converging to a nonisolated
point, using sequentiality and passing to a subsequence with distinct terms. In either case every
permutation extends by the identity. In the sequence case the limit is the only accumulation
point, and all but finitely many terms lie in each of its neighbourhoods. The extended
permutations contradict the group hypothesis.

The dense set of isolated points is therefore finite and closed, so it is the whole space.
$\blacksquare$
