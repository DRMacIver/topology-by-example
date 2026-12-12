---
name: Regular scattered spaces with a countable homeomorphism group are finite
kind: implication
hypotheses: [regular, scattered, countable-homeomorphism-group]
conclusion: finite
status: lean
lean: TopologyByExample.HomeoGroups.regular_scattered_countableHomeo_finite
---
## Statement

Every [regular](../properties/regular.md) [scattered](../properties/scattered.md) space with a
[countable homeomorphism group](../properties/countable-homeomorphism-group.md)
is [finite](../properties/finite.md).

## Proof

Suppose the space were infinite. It would have an infinite discrete
subspace $D$ whose [permutations all extend](regular-scattered-extend-permutations.md)
to homeomorphisms of the space. The permutations of $D$ form an
[uncountable group](discrete-countable-homeo-implies-finite.md).
Distinct permutations have distinct extensions, contradicting countability. $\blacksquare$
