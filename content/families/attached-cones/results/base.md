---
name: The original space as a closed subspace
order: 1
status: lean
lean: TopologyByExample.AttachedCone.closedEmbedding
---
## Statement

The map $x\mapsto ((x,1),0)$ embeds $X$ as a closed subspace of
$A(X)$.

## Proof

Height one in the cone is a copy of $X$ with its original topology.
Its complement is open, including at the apex. Compose this closed
embedding with the [zero section](../../../theorems/attached-lines-zero-section.md). $\blacksquare$
