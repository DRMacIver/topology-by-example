---
name: Separable countable dense homogeneous spaces with countable homeomorphism group are countable
kind: implication
hypotheses: [separable, countable-dense-homogeneous, countable-homeomorphism-group]
conclusion: countable
status: lean
lean: TopologyByExample.HomeoGroups.separable_cdh_countableHomeo_countable
---
## Statement

Every [separable](../properties/separable.md) [countable dense homogeneous](../properties/countable-dense-homogeneous.md) space with a [countable homeomorphism group](../properties/countable-homeomorphism-group.md) is [countable](../properties/countable.md).

## Proof

If the space is nonempty, the [stabiliser of any point](cdh-countable-stabilizer.md) is countable as a subgroup of a countable group. The empty space is countable as well. $\blacksquare$
