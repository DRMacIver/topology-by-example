---
name: 'Products of two spaces with Euclidean half-space charts of a fixed dimension have half-space charts of a fixed dimension'
kind: transfer
operator: product
clauses:
  - [~arg1.locally-n-euclidean-half-space, ~arg2.locally-n-euclidean-half-space, result.locally-n-euclidean-half-space]
status: lean
lean: TopologyByExample.BoundaryGerms.prod_fixed
lean_proof: TopologyByExample.BoundaryGerms.prod_fixed (b := true)
---
## Statement

If $X$ and $Y$ are both
[locally $n$-dimensional Euclidean half-spaces](../properties/locally-n-euclidean-half-space.md),
possibly with different values of $n$, then their
[product](../operators/product.md) is locally an $n$-dimensional Euclidean
half-space for some $n$.

## Proof

Let $m$ and $n$ be the dimensions of $X$ and $Y$. We find charts of the
product in dimension $m+n$. Take products of charts. If either dimension is
zero, the corresponding model is a point, and the product of the two models is
the other model. Otherwise keep the $m+n-2$
ordinary real coordinates and combine the two nonnegative
heights by the homeomorphism
$$
[0,\infty)^2\longrightarrow \mathbb R\times[0,\infty),
\qquad (x,y)\longmapsto (x-y,\min(x,y)).
$$
Its continuous inverse sends $(u,v)$ to
$(v+\max(u,0),v+\max(-u,0))$. This gives the required chart
even at a corner. $\blacksquare$

The product of two Hausdorff second countable spaces is again Hausdorff and
second countable. So the product of two
[topological manifolds with boundary](../properties/topological-manifold-with-boundary.md)
is a topological manifold with boundary, and its dimension is the sum of
their dimensions.
