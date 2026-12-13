---
name: Homogeneous spaces with countably many homeomorphisms that fail T₀ are finite
kind: implication
hypotheses: [homogeneous, ~t0, countable-homeomorphism-group]
conclusion: finite
status: lean
lean: TopologyByExample.HomeoGroups.finite_of_homogeneous_not_t0_countableHomeo
---
## Statement

A [homogeneous](../properties/homogeneous.md) space with a
[countable homeomorphism group](../properties/countable-homeomorphism-group.md)
that fails [$T_0$](../properties/t0.md) is [finite](../properties/finite.md).

## Proof

Partition the space by equality of neighbourhood filters. Permutations
within the classes can be chosen independently to give a homeomorphism,
since every open set is a union of classes.

Each class is finite. Otherwise its full permutation group, which acts
by homeomorphisms fixing the other classes pointwise, would be
[uncountable](discrete-countable-homeo-implies-finite.md). Moreover,
only finitely many classes can have more than one point. Given infinitely
many such classes, choose a pair in each of countably many of them.
Swapping any selection of these pairs would give uncountably many
homeomorphisms.

Failure of $T_0$ gives a point with an indistinguishable partner.
By homogeneity every point has such a partner. Thus the finitely many
nonsingleton classes exhaust the space. $\blacksquare$
