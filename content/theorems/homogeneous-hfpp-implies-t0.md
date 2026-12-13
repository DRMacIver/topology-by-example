---
name: Homogeneous spaces with the homeomorphism fixed-point property are T₀
kind: implication
hypotheses: [homogeneous, homeomorphism-fixed-point-property]
conclusion: t0
status: lean
lean: TopologyByExample.HomeoGroups.t0_of_homogeneous_hfpp
---
## Statement

Every [homogeneous](../properties/homogeneous.md) space with the
[homeomorphism fixed-point property](../properties/homeomorphism-fixed-point-property.md)
is [$T_0$](../properties/t0.md).

## Proof

If two distinct points have the same neighbourhood filter, homogeneity
gives every point an indistinguishable partner. Partition the space by
equality of neighbourhood filters. Every class then has at least two
points and admits a fixed-point-free permutation. Use a cyclic shift
on a finite class. An infinite class can be partitioned into pairs
since multiplying an infinite cardinal by two leaves it unchanged, so
interchange the two members of each pair.

Together these permutations give a fixed-point-free bijection. Every
open set is a union of classes and is therefore preserved, making this
bijection a homeomorphism. $\blacksquare$
