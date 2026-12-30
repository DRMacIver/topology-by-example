---
name: 'The midpoint section projects bijectively onto the ordinary prism'
kind: general
concerns:
  properties: [submetrizable, first-countable, t2]
status: lean
lean: TopologyByExample.LuzinResolution.Midpoint.projection
---
## Statement

In the [resolved prism](resolved-prism.md) $X_E$, the **midpoint
section** $M_E$ consists of all points except the nonmidpoints of
the exceptional fibres. In other words, over $(x,0,0)$ for $x\in E$
keep only $z_x=0$. Give $M_E$ the subspace topology.

The projection $\pi:M_E\to B$ onto the ordinary triangular prism
is a continuous bijection. Thus $M_E$ is
[submetrizable](../properties/submetrizable.md).

## Proof

The projection is a restriction of a coordinate projection.
Over every point of $B$ the defining equations determine all
coordinates except possibly one, and each determined value
lies in $[-1,1]$. The midpoint requirement fixes the remaining
value uniquely. Pulling back the Euclidean metric now gives a
coarser metrizable topology on $M_E$. $\blacksquare$
