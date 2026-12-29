---
name: A continuous surjection onto the real line
order: 1
status: lean
lean: TopologyByExample.RationalColumnBridges.real_image
---
## Statement

The function from the [space of doubled bridges](../index.md) to
the [real line](../../real-line/index.md) taking the value $q$ on
$C_q$ and the common limit of $s$ and $t$ on each $b(s,t,i)$ is
continuous and surjective.

## Proof

The function is constant on each open column. At a bridge point,
every open neighbourhood of the common limit contains all sufficiently
late terms of both sequences, so its inverse image contains a basic
neighbourhood of the bridge point.

Every real number is the limit of some rational sequence $s$ and
hence is the image of $b(s,s,0)$. $\blacksquare$
