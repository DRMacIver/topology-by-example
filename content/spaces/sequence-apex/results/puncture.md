---
name: 'Deleting the apex gives a totally separated space'
order: 4
status: lean
lean: TopologyByExample.SequenceApex.separated
---
## Statement

The puncture $X\setminus\{p\}$ is
[totally separated](../../../properties/totally-separated.md).

## Proof

Projection to the label is continuous there, since the topology
refines that inherited from the strip. It is injective, as different entries [occupy different labels](choices.md). For distinct points, some coordinate
of their labels differs. Its two fibres give a clopen separation. $\blacksquare$
