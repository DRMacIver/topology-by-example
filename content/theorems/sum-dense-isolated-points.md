---
name: 'A disjoint sum has dense isolated points iff both summands do'
kind: transfer
operator: sum
rule: iff-all
property: dense-isolated-points
status: lean
lean: TopologyByExample.DenseIsolatedPoints.sum_iff
---
## Statement

The [sum](../operators/sum.md) $X\sqcup Y$ has a
[dense set of isolated points](../properties/dense-isolated-points.md)
if and only if both $X$ and $Y$ do.

## Proof

The summands are open, so a point is isolated in the sum exactly when it is
isolated in its own summand. A set is dense in the sum exactly when its
intersection with each summand is dense there. $\blacksquare$
