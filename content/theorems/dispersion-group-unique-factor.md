---
name: Uniqueness of the countable factor in the circle product
kind: general
concerns:
  properties: [admits-topological-group-structure, has-countable-dispersion-set, t2, totally-disconnected]
  spaces: [circle]
status: lean
lean: TopologyByExample.DispersionCosets.quotient_unique
---
## Statement

Let $G$ be a Hausdorff [topological group](../properties/admits-topological-group-structure.md)
with a [countable dispersion set](../properties/has-countable-dispersion-set.md)
and a loop representing a nonidentity element of a fundamental group.
Write $H$ for the path component of the identity. If $G$ is homeomorphic
to $S^1\times Y$ with $Y$ [totally disconnected](../properties/totally-disconnected.md),
then $Y$ is homeomorphic to $G/H$.

## Proof

The quotient $G/H$ is a [countable zero-dimensional Hausdorff group](dispersion-group-countable-quotient.md).
The subgroup $H$ is a [circle](curve-group-circle-components.md), so it is compact,
closed and first countable. The [subgroup product theorem](countable-index-closed-subgroup-product.md)
gives $G\cong S^1\times G/H$. The resulting homeomorphism
$S^1\times G/H\to S^1\times Y$ [descends](totally-disconnected-factor.md)
to a homeomorphism $G/H\to Y$. $\blacksquare$
