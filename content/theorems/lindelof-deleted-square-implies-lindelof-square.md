---
name: Restoring the diagonal of a Lindelöf deleted square
kind: implication
hypotheses: [lindelof-deleted-square]
conclusion: lindelof-square
status: lean
lean: TopologyByExample.LindelofDeletedSquare.square
---
## Statement

Every space with a [Lindelöf deleted square](../properties/lindelof-deleted-square.md) has a [Lindelöf square](../properties/lindelof-square.md).

## Proof

The space is [Lindelöf](lindelof-deleted-square-implies-lindelof.md).
The diagonal is its continuous image. The square is the union of this
Lindelöf set and the Lindelöf deleted square. $\blacksquare$
