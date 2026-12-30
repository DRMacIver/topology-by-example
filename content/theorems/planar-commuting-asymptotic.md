---
name: 'Common fixed points under pointwise asymptotic nonexpansion'
kind: general
concerns:
  properties: [continuum-space, connected, fixed-point-property]
status: lean
lean: TopologyByExample.PlanarLipschitz.common_fixed_asymptotic
---
## Statement

Let $K$ be a nonempty plane [continuum](../properties/continuum-space.md)
with [connected](../properties/connected.md) complement.
Let $(f_i)_{i\in I}$ be commuting continuous self-maps of $K$
such that for each $i$ and each pair $x,y\in K$,
$$
\limsup_{n\to\infty}|f_i^n(x)-f_i^n(y)|\le |x-y|.
$$
Then there is a common fixed point. The bound need not be
uniform in $i,x,y$.

## Proof

For every $i$ take the constant sequence $1,1,\ldots$.
Its nonempty finite sums comprise all positive integers.
Omitting the first iterate has no effect on the upper limit,
so the [finite sums criterion](planar-commuting-finite-sums.md)
applies. $\blacksquare$
