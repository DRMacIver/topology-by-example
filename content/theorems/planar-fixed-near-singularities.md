---
name: 'Local nonexpansiveness at successive failures of local connectedness'
kind: general
concerns:
  properties: [continuum-space, connected, fixed-point-property, locally-connected]
status: lean
lean: TopologyByExample.PlanarLipschitz.fixed_near_singularities
---
## Statement

Let $K$ be a nonempty plane [continuum](../properties/continuum-space.md)
with [connected](../properties/connected.md) complement and let
$f:K\to K$ be continuous. Let $S$ consist of the points of $K$ which do not have
arbitrarily small connected neighbourhoods in $K$.

Suppose that for each $z\in S$ with $f(z)\in S$ there is a relative
neighbourhood $V$ of $z$ in $K$ on which $f$ is nonexpansive, so
$|f(x)-f(y)|\le |x-y|$ for every $x,y\in V$. Then $f$ has a fixed
point.

## Proof

If $f$ has no fixed point, the
[expansion theorem](planar-singular-expansion.md) gives $z\in S$
with $f(z)\in S$ such that every relative neighbourhood of $z$
contains a strictly expanded pair. Taking the neighbourhood in the
hypothesis gives a contradiction. $\blacksquare$
