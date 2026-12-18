---
name: One-point compactification reflects semi-Hausdorff separation
kind: transfer
operator: one-point-compactification
clauses:
  - [~result.semi-hausdorff, arg1.semi-hausdorff]
status: lean
lean: TopologyByExample.semiHausdorff_of_onePoint
---
## Statement

If the [one-point compactification](../operators/one-point-compactification.md)
of $X$ is [semi-Hausdorff](../properties/semi-hausdorff.md),
then so is $X$.

## Proof

The inclusion is an open embedding. For any continuous open map,
inverse images commute with both closure and interior. Thus the trace
of a regular open set on $X$ is regular open. A regular open set
separating two points of $X$ in the compactification therefore
separates them in $X$ after restriction. $\blacksquare$
