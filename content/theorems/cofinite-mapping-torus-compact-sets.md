---
name: 'A subset of a cofinite mapping torus is compact exactly when its projection and slices are'
kind: general
concerns:
  properties: [compact, has-cofinite-topology]
status: lean
lean: TopologyByExample.CofiniteTorus.compact_iff
---
## Statement

For a subset $K$ of the
[cofinite mapping torus](cofinite-mapping-torus.md) $T(g,C)$,
[compactness](../properties/compact.md) is equivalent to compactness of all of the sets
$$
\{x:L_x\cap K\ne\varnothing\},\qquad
\{x:q(x,t)\in K\}\quad(t\in C).
$$
Here a vertex $q(x,b)=q(g(x),a)$ in $K$ puts both $x$ and $g(x)$ in the first set.

## Proof

The quotient is continuous, closed and finite-to-one. Thus $K$
is compact if and only if $q^{-1}K$ is compact. Apply the
[compactness test for products with a cofinite factor](compact-subsets-cofinite-product.md)
to this preimage. $\blacksquare$
