---
name: Products of spaces modelled on Euclidean half-spaces of fixed dimensions
kind: transfer
operator: product
clauses:
  - [~arg1.locally-n-euclidean-half-space, ~arg2.locally-n-euclidean-half-space, result.locally-n-euclidean-half-space]
status: lean
lean: TopologyByExample.BoundaryGerms.prod_fixed
lean_proof: TopologyByExample.BoundaryGerms.prod_fixed (b := true)
---
## Statement

Suppose $X$ and $Y$ have
[Euclidean half-space charts of fixed dimensions](../properties/locally-n-euclidean-half-space.md)
$m$ and $n$, respectively. Their product has half-space charts
of dimension $m+n$. In particular a product of two topological
manifolds with boundary is again a topological manifold with boundary.

## Proof

Take products of charts. If either dimension is zero, the
corresponding model is a point. Otherwise keep the $m+n-2$
ordinary real coordinates and combine the two nonnegative
heights by the homeomorphism
$$
[0,\infty)^2\longrightarrow \mathbb R\times[0,\infty),
\qquad (x,y)\longmapsto (x-y,\min(x,y)).
$$
Its continuous inverse sends $(u,v)$ to
$(v+\max(u,0),v+\max(-u,0))$. This gives the required chart
even at a corner. For the manifold assertion, the product also
inherits the Hausdorff and second countability conditions.
$\blacksquare$
