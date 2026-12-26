---
name: Covering dimension of a cofinite-point extension
kind: transfer
operator: cofinite-point
clauses:
  - [~arg1.t2, result.dim-at-most-one]
status: lean
lean: TopologyByExample.CofinitePoint.dimAtMostOne
lean_proof: fun h ↦ @TopologyByExample.CofinitePoint.dimAtMostOne X _ h
---
## Statement

If $X$ is [Hausdorff](../properties/t2.md), its
[cofinite-point extension](../operators/cofinite-point.md) has
[dimension at most one](../properties/dim-at-most-one.md).

## Proof

Given a finite open cover, retain a member $U$ containing the added
point. For each of the finitely many remaining points choose a cover
member containing it. The Hausdorff axiom gives these points pairwise
disjoint open neighbourhoods in $X$. Intersect each neighbourhood with
its chosen cover member and take the union of the resulting sets for
each member other than $U$, using the empty set at any unused index.
These unions are open in the extension
because $X$ is open. Together with $U$ they still cover the space, and
no point belongs to more than two of them. $\blacksquare$
