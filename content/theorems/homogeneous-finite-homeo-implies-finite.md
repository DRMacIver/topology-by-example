---
name: Homogeneous spaces with a finite homeomorphism group are finite
kind: implication
hypotheses:
- homogeneous
- finite-homeomorphism-group
conclusion: finite
status: lean
lean: TopologyByExample.HomeoGroups.homogeneous_finiteHomeo_finite
---
## Statement

Every [homogeneous](../properties/homogeneous.md) space with a [finite homeomorphism group](../properties/finite-homeomorphism-group.md) is [finite](../properties/finite.md).

## Proof

If the space is nonempty, evaluation at a fixed basepoint is a surjection from the finite group $\operatorname{Homeo}(X)$ onto $X$. $\blacksquare$
