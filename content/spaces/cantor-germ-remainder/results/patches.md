---
name: 'Every point has a countable compact open neighbourhood'
status: lean
lean: TopologyByExample.BoundaryGerms.Assignment.small_patch
---
## Statement

Every point of [the space](../index.md) has a countable
[compact](../../../properties/compact.md) open neighbourhood.

## Proof

Consider the patches $P_x$ of the [construction](../index.md).
Each is countable by induction on rank, being contained in its
centre together with countably many patches of lower rank.

In the original Cantor topology, $P_x$ is closed and near each
$z\in P_x$ it agrees with $P_z$. Prove both assertions by the
same induction. At $x$ there is nothing to check. At a point
$z\ne x$ we are inside one clopen set $B_n(x)$, where the patch
is either empty or agrees with a patch of lower rank.

In particular two patches agree near each point of their
intersection. So each is open in the new topology, with its
original relative topology, and remains compact. $\blacksquare$
