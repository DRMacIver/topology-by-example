---
name: Every subspace has a Lindelöf square
status: lean
lean: TopologyByExample.ProjectiveParity.Family.subspace
order: 30
---
## Statement

For each $S\subseteq X$, the square $S^2$ is [Lindelöf](../../../properties/lindelof.md).

## Proof

Write $S_i=S\cap X_i$. The squares $S_i^2$ are Lindelöf
by [the single-colour theorem](../../../theorems/souslin-marker-subspace-squares-one-colour.md)
applied to the three projected trees. For $i\ne j$, each
$S_i\times S_j$ is a subspace of a
[hereditarily Lindelöf mixed product](mixed-products.md).
Combine these nine Lindelöf subspaces. $\blacksquare$
