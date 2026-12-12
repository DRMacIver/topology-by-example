---
name: Countable uniquely homogeneous spaces have countable homeomorphism groups
kind: implication
hypotheses: [countable, uniquely-homogeneous]
conclusion: countable-homeomorphism-group
status: lean
lean: TopologyByExample.HomeoGroups.countable_uniquelyHomogeneous_countableHomeo
---
## Statement

Every [countable](../properties/countable.md)
[uniquely homogeneous](../properties/uniquely-homogeneous.md) space has a
[countable homeomorphism group](../properties/countable-homeomorphism-group.md).

## Proof

If the space is nonempty, evaluation at a fixed point is a bijection
from the homeomorphism group to the space by unique homogeneity.
The empty space has only the identity homeomorphism. $\blacksquare$
