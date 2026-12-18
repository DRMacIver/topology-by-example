---
name: 'The two-level covering space is path connected'
kind: general
concerns:
  properties: [path-connected, alexandrov]
  spaces: [countable-two-level-space]
status: lean
lean: TopologyByExample.TwoTops.Cover.pathConnected
---
## Statement

For every group $G$, the [covering space $E_G$](two-level-group-cover.md)
is [path connected](../properties/path-connected.md).

## Proof

For all $i,g$, each of $a_g,b_{gi}$ specialises to $p_{i,g}$, giving
paths from the two upper points to that lower point by changing value
only at the endpoint. Thus $a_1$ is joined to $b_g$ through $p_{g,1}$,
and $b_g$ is joined to $a_g$ through $p_{1,g}$. Every lower point is
joined to one of the $a_g$. $\blacksquare$
