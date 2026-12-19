---
name: The quotient by the identity path component is countable and zero-dimensional
kind: general
concerns:
  properties: [admits-topological-group-structure, t2, has-countable-dispersion-set, finite-fundamental-group, countable, zero-dimensional]
status: lean
lean: TopologyByExample.DispersionCosets.quotient
---
## Statement

Let $G$ be a [Hausdorff](../properties/t2.md)
[topological group](../properties/admits-topological-group-structure.md)
with a [countable dispersion set](../properties/has-countable-dispersion-set.md)
and a nontrivial fundamental group at some point. If $H$ is the path
component of the identity, then $G/H$ is a countable Hausdorff
[zero-dimensional](../properties/zero-dimensional.md) group.

## Proof

Pointwise multiplication and inversion of paths make $H$ a subgroup.
Conjugation fixes the identity, so $H$ is normal. Translations carry
$H$ to the other path components. Each is a
[circle](dispersion-group-circle-components.md), hence connected
and nondegenerate. Each therefore meets any dispersion set, so a
countable dispersion set maps onto $G/H$.

The subgroup $H$ is compact, hence closed in $G$. The projection is
open since the saturation of an open set is a union of translates.
Thus $G/H$ is a topological group with closed singletons. It is
[completely regular](admits-group-implies-completely-regular.md),
hence Hausdorff, and [zero-dimensional by countability](countable-completely-regular-implies-zero-dimensional.md). $\blacksquare$
