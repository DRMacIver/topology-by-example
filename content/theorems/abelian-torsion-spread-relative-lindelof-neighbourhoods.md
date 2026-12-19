---
name: Lindelöfness from neighbourhoods covered by countable subfamilies
kind: general
concerns:
  properties: [abelian-homeomorphism-group, torsion-homeomorphism-group, countable-spread, lindelof]
status: lean
lean: TopologyByExample.OrbitRestrictions.lindelof_periodic
---
## Statement

Let $X$ have [countable spread](../properties/countable-spread.md).
Suppose its homeomorphism group is
[abelian](../properties/abelian-homeomorphism-group.md) and
[torsion](../properties/torsion-homeomorphism-group.md), with at most
countably many orbits. Suppose also that every point has a neighbourhood
$B$ such that every open cover of $X$ has a countable subfamily covering
$B$. Then $X$ is [Lindelöf](../properties/lindelof.md).

## Proof

For one point $p$ in each orbit, choose such a neighbourhood $B_p$.
Countably many translates of its interior
[cover the orbit](abelian-torsion-spread-orbit-cover.md). Thus $X$ is
covered by countably many translates $g[B_p]$.

Given an open cover of $X$, pull it back along $g$ and choose countably
many preimages covering $B_p$. The corresponding original sets cover
$g[B_p]$. Taking the union of these countably many selections gives
a countable subcover. $\blacksquare$
