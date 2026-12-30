---
name: 'A minimal invariant subcontinuum carrying uniform failures of local connectedness'
kind: general
concerns:
  properties: [continuum-space, connected, fixed-point-property, locally-connected]
status: lean
lean: TopologyByExample.PlanarLipschitz.obstructed_continuum
---
## Statement

Let $K$ be a nonempty plane [continuum](../properties/continuum-space.md)
with [connected](../properties/connected.md) complement and let
$f:K\to K$ be continuous without fixed points.

There is a nonempty subcontinuum $M\subseteq K$ with $f(M)=M$
such that $M$ has no proper nonempty subcontinuum $S$ satisfying
$f(S)\subseteq S$. The displacement $x-f(x)$ has a continuous
real argument on $M$.

Moreover, there are $b>0$ and a nonempty compact $L\subseteq M$
such that $f(L)=L$, every forward orbit in $L$ is dense in $L$,
and for every $x\in L$ the relative ball $M\cap B(x,b)$ contains
no connected neighbourhood of $x$ in $M$.

## Proof

Choose a [minimal invariant subcontinuum](minimal-invariant-continuum.md)
$M$. Take [displacement data](planar-displacement-scale.md)
on $K$ and [restrict them to $M$](planar-invariant-displacement.md).
The [successive detours](planar-escaping-detours.md) on $M$
therefore exist even if $M$ separates the plane. The
[limiting orbit argument](planar-minimal-bad-set.md) applied to
those detours now gives $b$ and $L$. In this application the
detours and all the neighbourhoods are taken relative to $M$.
$\blacksquare$
