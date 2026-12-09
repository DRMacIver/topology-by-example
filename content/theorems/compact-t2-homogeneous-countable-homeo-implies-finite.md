---
name: Compact Hausdorff homogeneous spaces with a countable homeomorphism group are
  finite
kind: implication
hypotheses:
- compact
- t2
- homogeneous
- countable-homeomorphism-group
conclusion: finite
status: lean
lean: TopologyByExample.HomeoGroups.compact_t2_homogeneous_countableHomeo_finite
---
## Statement

Every [compact](../properties/compact.md) [Hausdorff](../properties/t2.md) [homogeneous](../properties/homogeneous.md) space with a [countable homeomorphism group](../properties/countable-homeomorphism-group.md) is [finite](../properties/finite.md).

## Proof

By homogeneity and countability of $\operatorname{Homeo}(X)$, the space $X$ is countable. A compact Hausdorff space is Baire, so some singleton must have nonempty interior and is therefore open; by homogeneity every singleton is open, and compactness makes $X$ finite. $\blacksquare$
