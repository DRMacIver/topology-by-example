---
name: 'Paths in a block'
status: lean
lean: TopologyByExample.DirectionalInterval.Block.isPathConnected
order: 4
---
## Statement

Every block is path connected.

## Proof

Join any two ordinary labels by linear interpolation of their
levels, taking ordinary labels throughout. This is continuous
because the ordinary labels have the usual real topology.

From a label $L(t)$ take a straight segment to an ordinary point
strictly below $t$ in the block, using ordinary labels after the
initial point. Continuity there follows from the left sector.
From $R(t)$ take the segment to an ordinary point strictly above
$t$, using the right sector. The choices exist even at the
endpoints, since the block contains all ordinary interior labels
and its endpoints point inwards. Concatenating these paths gives
the assertion. $\blacksquare$
