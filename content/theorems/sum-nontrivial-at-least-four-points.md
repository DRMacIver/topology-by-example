---
name: A sum of two spaces with at least two points each has at least four points
kind: transfer
operator: sum
clauses:
  - [arg1.subsingleton, arg2.subsingleton, result.at-least-four-points]
status: lean
lean: TopologyByExample.SmallCardinalities.four_sum
---
## Statement

If $X$ and $Y$ have at least two points each, their [sum](../operators/sum.md)
has [at least four points](../properties/at-least-four-points.md).

## Proof

Each summand contributes two points, and the summands are disjoint. $\blacksquare$
