---
name: Deleting a $G_\delta$-diagonal from a Lindelöf square
kind: implication
hypotheses: [lindelof-square, gdelta-diagonal]
conclusion: lindelof-deleted-square
status: lean
lean: TopologyByExample.lindelof_deleted_square
---
## Statement

A space with a [Lindelöf square](../properties/lindelof-square.md) and a [$G_\delta$-diagonal](../properties/gdelta-diagonal.md) has a [Lindelöf deleted square](../properties/lindelof-deleted-square.md).

## Proof

The complement of a $G_\delta$-diagonal is a countable union of
closed subsets of the square. Each is Lindelöf, hence so is the union. $\blacksquare$
