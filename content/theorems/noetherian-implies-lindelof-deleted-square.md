---
name: Noetherian spaces have Lindelöf deleted squares
kind: implication
hypotheses: [noetherian]
conclusion: lindelof-deleted-square
status: lean
lean: TopologyByExample.LindelofDeletedSquare.of_noetherian
---
## Statement

Every [Noetherian space](../properties/noetherian.md) has a
[Lindelöf deleted square](../properties/lindelof-deleted-square.md).

## Proof

For a nonempty Noetherian space the
[square is Noetherian](product-noetherian.md), so every subspace is
compact. In particular the deleted square is compact and hence Lindelöf.
The empty space has empty deleted square. $\blacksquare$
