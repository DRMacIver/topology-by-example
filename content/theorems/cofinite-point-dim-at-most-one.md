---
name: A dimension bound for cofinite-point extensions
kind: transfer
operator: cofinite-point
clauses:
  - [~arg1.t2, result.dim-at-most-one]
status: lean
lean: TopologyByExample.CofinitePoint.dimAtMostOne
lean_proof: 'fun _ ↦ TopologyByExample.CofinitePoint.dimAtMostOne'
---
## Statement

The [cofinite-point extension](../operators/cofinite-point.md) of any
[Hausdorff](../properties/t2.md) space has
[covering dimension at most one](../properties/dim-at-most-one.md).

## Proof

In a finite open cover, keep one member $U$ containing the new point.
Only finitely many points remain uncovered. In the original space choose
pairwise disjoint open neighbourhoods of these points, each lying in a
member of the cover. This is possible by separating every pair and taking
finite intersections.

Shrink each cover member other than $U$ to the union of the neighbourhoods
assigned to it. These sets are open in the extension, and together with
$U$ they cover it. Each point lies in at most one of them besides $U$.
$\blacksquare$
