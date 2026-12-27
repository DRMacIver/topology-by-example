---
name: 'The directional labels form the double arrow'
status: lean
lean: TopologyByExample.DirectionalInterval.embedding_arrow
order: 1
---
## Statement

The map from the [double arrow](../../../spaces/double-arrow/index.md) to
$D$ sending $(t,0)$ to $L(t)$ and $(t,1)$ to $R(t)$ is an embedding.

## Proof

The map is injective and preserves levels. At $L(t)$ its sector
pulls back to the open initial ray below $(t,1)$ when $t<1$,
and to the whole double arrow when $t=1$. At $R(t)$ the sector
pulls back to the open final ray above $(t,0)$ when $t>0$,
and to the whole space when $t=0$. Since the projection of the
double arrow onto its real coordinate is continuous, this proves
continuity.

These rays, together with inverse images of open real rays under
the level map, include every open initial and final ray of the
double arrow. The induced topology therefore contains the order
topology. $\blacksquare$
