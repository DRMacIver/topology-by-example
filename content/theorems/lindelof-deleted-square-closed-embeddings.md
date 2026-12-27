---
name: Closed subspaces inherit Lindelöf deleted squares
kind: general
concerns: {properties: [lindelof-deleted-square]}
status: lean
lean: TopologyByExample.LindelofDeletedSquare.of_closedEmbedding
---
## Statement

If $Y$ has a [Lindelöf deleted square](../properties/lindelof-deleted-square.md) and $X$ embeds in $Y$ as a closed subspace,
then $X$ has a Lindelöf deleted square.

## Proof

The product of the embedding with itself gives a closed embedding
$X^2\to Y^2$. The preimage of the deleted square of $Y$ is exactly
the deleted square of $X$. Thus it is homeomorphic to a closed subspace
of a Lindelöf space. $\blacksquare$
