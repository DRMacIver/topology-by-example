---
name: Separable uniquely homogeneous countable dense homogeneous spaces are discrete
kind: implication
hypotheses: [separable, countable-dense-homogeneous, uniquely-homogeneous]
conclusion: discrete
status: lean
lean: TopologyByExample.HomeoGroups.separable_cdh_uniquelyHomogeneous_discrete
---
## Statement

Every [separable](../properties/separable.md) [countable dense homogeneous](../properties/countable-dense-homogeneous.md) [uniquely homogeneous](../properties/uniquely-homogeneous.md) space is [discrete](../properties/discrete.md).

## Proof

If the space is nonempty, only the identity fixes any given point. The [point stabiliser criterion](cdh-countable-stabilizer.md) gives countability, hence [discreteness](countable-not-discrete-not-cdh.md). The empty space is discrete. $\blacksquare$
