---
name: Almost P duplicates of homogeneous spaces
kind: transfer
operator: alexandroff-duplicate
clauses:
  - [~arg1.t1, ~arg1.homogeneous, arg1.gdelta-points, result.almost-p-space]
status: lean
lean: TopologyByExample.AlexandroffDuplicate.almostP_of_homogeneous
lean_proof: >-
  fun ht hh ↦ @TopologyByExample.AlexandroffDuplicate.almostP_of_homogeneous _ _ ht hh
---
## Statement

Let $X$ be a [homogeneous](../properties/homogeneous.md)
[$T_1$ space](../properties/t1.md) in which some singleton is not
a [$G_\delta$](../properties/gdelta-points.md). Its
[Alexandroff duplicate](../operators/alexandroff-duplicate.md) is
an [almost P-space](../properties/almost-p-space.md).

## Proof

If any singleton were a $G_\delta$, homeomorphisms carrying its
point to any other would make every singleton a $G_\delta$.
Thus no singleton is a $G_\delta$, and the
[singleton criterion](alexandroff-duplicate-almost-p-singletons.md)
applies vacuously. $\blacksquare$
