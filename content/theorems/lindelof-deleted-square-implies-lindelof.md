---
name: Projection of the deleted square
kind: implication
hypotheses: [lindelof-deleted-square]
conclusion: lindelof
status: lean
lean: TopologyByExample.LindelofDeletedSquare.lindelof
---
## Statement

Every space with a [Lindelöf deleted square](../properties/lindelof-deleted-square.md) is [Lindelöf](../properties/lindelof.md).

## Proof

The first projection from the deleted square is a continuous
surjection whenever there are two distinct points in the space.
A space with at most one point is compact. $\blacksquare$
