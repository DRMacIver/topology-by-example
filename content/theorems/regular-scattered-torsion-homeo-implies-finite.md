---
name: Regular scattered spaces with a torsion homeomorphism group are finite
kind: implication
hypotheses: [regular, scattered, torsion-homeomorphism-group]
conclusion: finite
status: lean
lean: TopologyByExample.HomeoGroups.regular_scattered_torsion_finite
---
## Statement

Every [regular](../properties/regular.md) [scattered](../properties/scattered.md) space with a
[torsion homeomorphism group](../properties/torsion-homeomorphism-group.md)
is [finite](../properties/finite.md).

## Proof

Suppose the space were infinite. It would have an infinite discrete
subspace $D$ whose [permutations all extend](regular-scattered-extend-permutations.md)
to homeomorphisms of the space. There is a [permutation of infinite order](discrete-torsion-homeo-implies-finite.md)
on $D$. Any extension has infinite order too, since every positive
iterate restricts to the corresponding iterate on $D$. $\blacksquare$
