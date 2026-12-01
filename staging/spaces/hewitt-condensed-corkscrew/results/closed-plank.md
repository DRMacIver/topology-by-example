---
name: Closed plank quadrants
status: lean
lean: TopologyByExample.HewittCondensedCorkscrew.closedEmbedding_chart
order: 30
---
## Statement

Every integer quadrant in any original corkscrew embeds as a closed
copy of the deleted Tychonoff plank in $X$.

## Proof

First each $q_i$ is closed. For a closed $C\subseteq T_i$, the
preimage $q_i^{-1}(q_i(C))$ differs from $C$ only by adjoining points
among the two ends and the ordinary representatives, if present in
$T_i$, of the two attached points. On another copy $T_j$, the preimage
of $q_i(C)$ has at most two ends and two ordinary points, since the
ordinary parts of the copies are disjoint. These preimages are all
closed. Thus $q_i(C)$ is closed by the final topology.

The [quadrant inclusion](../../tychonoff-corkscrew/results/closed-plank.md)
is a closed embedding in $T_i$. The composite with $q_i$ is continuous,
closed and injective, since $q_i$ retains the distinct ordinary points
of its own copy. $\blacksquare$
