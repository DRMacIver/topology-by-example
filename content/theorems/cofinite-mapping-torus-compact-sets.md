---
name: 'Compactness in a cofinite mapping torus'
kind: general
concerns:
  properties: [compact, has-cofinite-topology]
status: lean
lean: TopologyByExample.CofiniteTorus.compact_iff
---
## Statement

For a subset $K$ of the
[cofinite mapping torus](cofinite-mapping-torus.md) $T(g,C)$,
compactness is equivalent to compactness of all of the sets
$$
\{x:L_x\cap K\ne\varnothing\},\qquad
\{x:q(x,t)\in K\}\quad(t\in C).
$$
The first set counts a vertex under both labels at which it occurs.

## Proof

The quotient is continuous, closed and finite-to-one. Thus $K$
is compact if and only if $q^{-1}K$ is compact. Apply the
[compactness test for products with a cofinite factor](compact-subsets-cofinite-product.md)
to this preimage. $\blacksquare$
