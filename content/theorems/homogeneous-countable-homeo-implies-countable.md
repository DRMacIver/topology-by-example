---
name: Homogeneous spaces with a countable homeomorphism group are countable
kind: implication
hypotheses:
- homogeneous
- countable-homeomorphism-group
conclusion: countable
status: lean
lean: TopologyByExample.HomeoGroups.homogeneous_countableHomeo_countable
---
## Statement

Every [homogeneous](../properties/homogeneous.md) space with a [countable homeomorphism group](../properties/countable-homeomorphism-group.md) is [countable](../properties/countable.md).

## Proof

If the space is nonempty, evaluation at a basepoint maps $\operatorname{Homeo}(X)$ surjectively onto $X$. $\blacksquare$
