---
name: 'Dense isolated points in a product'
kind: transfer
operator: product
rule: iff-all
property: dense-isolated-points
conditions: [arg1.nonempty, arg2.nonempty]
forward_lean: TopologyByExample.DenseIsolatedPoints.prod
status: lean
lean: TopologyByExample.DenseIsolatedPoints.prod_iff
---
## Statement

A [product](../operators/product.md) of two spaces with
[dense isolated points](../properties/dense-isolated-points.md) has dense
isolated points. If both factors are nonempty, the converse holds.

## Proof

A point $(x,y)$ is isolated precisely when both $x$ and $y$ are isolated,
since the projections are open and products of two open sets are open.
If isolated points are dense in each factor, each nonempty open rectangle
contains such a pair. Conversely, for nonempty factors apply the density
condition to $U\times Y$ and $X\times V$ for arbitrary nonempty open sets
$U\subseteq X$ and $V\subseteq Y$. $\blacksquare$
