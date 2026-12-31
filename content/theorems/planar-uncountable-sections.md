---
name: 'Uncountable fibres of every real coordinate separating one point from its image'
kind: general
concerns:
  properties: [continuum-space, connected, fixed-point-property]
status: lean
lean: TopologyByExample.PlanarLipschitz.uncountable_levels
---
## Statement

Let $K$ be a nonempty plane [continuum](../properties/continuum-space.md)
with [connected](../properties/connected.md) dense complement.
Suppose $f:K\to K$ is continuous without fixed points. Then
there is an $x\in K$ such that for every continuous
$p:\mathbb C\to\mathbb R$ and $p(x)<t<p(f(x))$, the section
$K\cap p^{-1}(\{t\})$ is uncountable.

## Proof

Take the point given by the
[disjoint crossing theorem](planar-forced-crossings.md). The open
sets $\{p<t\}$ and $\{p>t\}$ are neighbourhoods of $x$ and
$f(x)$ respectively. Each of the uncountably many pairwise
disjoint subcontinua meeting both contains a point with value $t$
by connectedness. The points so obtained are distinct.
$\blacksquare$
